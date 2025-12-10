// chat_bot_tab.dart
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';
import 'package:tala_ai/providers/gemini.dart';
import 'package:url_launcher/url_launcher.dart';

class ChatBotTab extends StatefulWidget {
  const ChatBotTab({super.key});

  @override
  State<ChatBotTab> createState() => _ChatBotTabState();
}

class _ChatBotTabState extends State<ChatBotTab> {
  final _scrollController = ScrollController();
  final _textController = TextEditingController();

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const baseTextStyle = TextStyle(fontSize: 16, fontFamily: 'Rubik');

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),

            /// CHAT AREA
            Expanded(
              child: Consumer<GeminiProvider>(
                builder: (context, gemini, _) {
                  _scrollToBottom();

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(12),
                    itemCount:
                        gemini.messages.length + (gemini.isLoading ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == gemini.messages.length) {
                        return const Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(
                            'Lumi is typing...',
                            style: TextStyle(fontStyle: FontStyle.italic),
                          ),
                        );
                      }

                      final msg = gemini.messages[index];
                      final isUser = msg.sender == ChatSender.user;

                      return Align(
                        alignment: isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: EdgeInsets.only(
                            left: isUser ? 80 : 6,
                            right: isUser ? 6 : 80,
                            top: 6,
                            bottom: 6,
                          ),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isUser
                                ? Colors.blueAccent
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: isUser
                              ? Text(
                                  msg.text,
                                  style: baseTextStyle.copyWith(
                                    color: Colors.white,
                                  ),
                                )
                              : MarkdownBody(
                                  data: msg.text,
                                  selectable: true,
                                  styleSheet:
                                      MarkdownStyleSheet.fromTheme(
                                        Theme.of(context),
                                      ).copyWith(
                                        a: const TextStyle(
                                          color: Colors.blue,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                  onTapLink: (text, href, title) async {
                                    if (href == null) return;

                                    final uri = Uri.parse(href);

                                    if (await canLaunchUrl(uri)) {
                                      await launchUrl(
                                        uri,
                                        mode: LaunchMode.externalApplication,
                                      );
                                    }
                                  },
                                ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            /// INPUT AREA
            Padding(
              padding: const EdgeInsets.all(12),
              child: Consumer<GeminiProvider>(
                builder: (context, gemini, _) {
                  return Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _textController,
                          enabled: !gemini.isLoading,
                          decoration: const InputDecoration(
                            hintText: 'Ask Lumi something...',
                          ),
                          onSubmitted: (_) => _send(gemini),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: gemini.isLoading
                            ? null
                            : () => _send(gemini),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _send(GeminiProvider gemini) {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    _textController.clear();
    gemini.sendMessage(text);
  }

  // ✅ APP BAR WITH CONTROLS
  Widget _buildAppBar() {
    return Consumer<GeminiProvider>(
      builder: (context, gemini, _) {
        return Container(
          color: Colors.transparent,
          height: 80,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              /// ✅ NEW CONVERSATION
              IconButton(
                tooltip: 'New conversation',
                icon: const Icon(
                  Icons.add_circle_outline,
                  color: Color(0xFF4F200D),
                ),
                onPressed: gemini.createNewConversation,
              ),

              /// TITLE
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    SizedBox(
                      height: 28,
                      child: Text(
                        'Ask Lumi',
                        style: TextStyle(
                          color: Color(0xFF4F200D),
                          fontFamily: 'Copperplate_Gothic_Bold',
                          fontSize: 24,
                          letterSpacing: 4,
                        ),
                      ),
                    ),
                    Text(
                      'Your AI enrollment assistant',
                      style: TextStyle(
                        color: Color(0xFF4F200D),
                        fontFamily: 'Rubik',
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              /// ✅ CONVERSATION DROPDOWN
              PopupMenuButton<String>(
                tooltip: 'Conversations',
                icon: const Icon(Icons.history, color: Color(0xFF4F200D)),
                onSelected: (id) {
                  gemini.switchConversation(id);
                },
                itemBuilder: (context) {
                  return gemini.conversations.map((c) {
                    final isActive = c.id == gemini.activeConversationId;

                    return PopupMenuItem<String>(
                      value: c.id,
                      child: Row(
                        children: [
                          /// ✅ ACTIVE INDICATOR
                          if (isActive)
                            const Icon(
                              Icons.check_circle,
                              size: 16,
                              color: Colors.green,
                            )
                          else
                            const SizedBox(width: 16),

                          const SizedBox(width: 8),

                          /// ✅ TITLE
                          Expanded(
                            child: Text(
                              c.title,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: isActive
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: isActive
                                    ? Theme.of(context).colorScheme.primary
                                    : Colors.black,
                              ),
                            ),
                          ),

                          /// ✅ DELETE
                          IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              size: 18,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                              gemini.deleteConversation(c.id);
                            },
                          ),
                        ],
                      ),
                    );
                  }).toList();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
