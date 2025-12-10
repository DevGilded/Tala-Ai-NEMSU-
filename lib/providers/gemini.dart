import 'package:firebase_ai/firebase_ai.dart' as fb_ai;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

/// =======================
/// MODELS
/// =======================

enum ChatSender { user, bot }

class ChatMessage {
  final ChatSender sender;
  final String text;

  ChatMessage({required this.sender, required this.text});
}

class ChatConversation {
  final String id;
  String title;
  final List<ChatMessage> messages;
  fb_ai.ChatSession? chatSession;

  ChatConversation({
    required this.id,
    this.title = 'New conversation',
    List<ChatMessage>? messages,
  }) : messages = messages ?? [];
}

/// =======================
/// PROVIDER
/// =======================

class GeminiProvider extends ChangeNotifier {
  final _uuid = const Uuid();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  final Map<String, ChatConversation> _conversations = {};
  String? _activeConversationId;

  /// ✅ GETTERS
  List<ChatConversation> get conversations => _conversations.values.toList();

  String? get activeConversationId => _activeConversationId;

  ChatConversation? get _activeConversation => _activeConversationId == null
      ? null
      : _conversations[_activeConversationId];

  List<ChatMessage> get messages => _activeConversation?.messages ?? [];

  GeminiProvider() {
    _forceCreateFirstConversation();
  }

  /// =======================
  /// CONVERSATION CONTROL
  /// =======================

  /// ✅ Always ensure at least ONE conversation exists
  void _forceCreateFirstConversation() {
    if (_conversations.isEmpty) {
      final id = _uuid.v4();
      _conversations[id] = ChatConversation(id: id);
      _activeConversationId = id;
      notifyListeners();
    }
  }

  /// ✅ CREATE NEW CONVERSATION
  /// ❗ BLOCK if current conversation has NO messages
  void createNewConversation() {
    final current = _activeConversation;

    if (current != null && current.messages.isEmpty) {
      // 🚫 Prevent multiple empty conversations
      return;
    }

    final id = _uuid.v4();
    _conversations[id] = ChatConversation(id: id);
    _activeConversationId = id;

    notifyListeners();
  }

  /// ✅ SWITCH CONVERSATION
  void switchConversation(String id) {
    if (!_conversations.containsKey(id)) return;
    if (_activeConversationId == id) return;

    _activeConversationId = id;
    notifyListeners();
  }

  /// ✅ DELETE CONVERSATION
  void deleteConversation(String id) {
    _conversations.remove(id);

    if (_activeConversationId == id) {
      _activeConversationId = _conversations.isNotEmpty
          ? _conversations.keys.first
          : null;
    }

    _forceCreateFirstConversation();
    notifyListeners();
  }

  /// =======================
  /// KNOWLEDGE LOOKUP
  /// =======================

  Future<String> _retrieveRelevantInfo(String userInput) async {
    final knowledge = await rootBundle.loadString(
      'assets/knowledge/enrollment_info.txt',
    );

    final keywords = userInput
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((w) => w.length > 3);

    final relevantLines = knowledge
        .split('\n')
        .where(
          (line) => keywords.any((word) => line.toLowerCase().contains(word)),
        )
        .toList();

    return relevantLines.isEmpty
        ? 'No specific context found.'
        : relevantLines.join('\n');
  }

  /// =======================
  /// SEND MESSAGE
  /// =======================

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final convo = _activeConversation;
    if (convo == null) return;

    /// ✅ USER MESSAGE
    convo.messages.add(ChatMessage(sender: ChatSender.user, text: text));

    /// ✅ AUTO TITLE FROM FIRST MESSAGE
    if (convo.messages.length == 1) {
      convo.title = _generateTitle(text);
    }

    _isLoading = true;
    notifyListeners();

    try {
      final relevantContext = await _retrieveRelevantInfo(text);

      final systemPrompt = await rootBundle.loadString(
        'assets/prompts/student_chat_system_prompt.md',
      );

      final augmentedPrompt =
          '''
Based on the following context, answer the user's question.
If the context does not contain the answer, say you don't have that information.

Context:
---
$relevantContext
---

User Question:
$text
''';

      convo.chatSession ??= fb_ai.FirebaseAI.googleAI()
          .generativeModel(
            model: 'gemini-2.5-flash',
            systemInstruction: fb_ai.Content.text(systemPrompt),
          )
          .startChat(
            history: convo.messages.map((m) {
              final role = m.sender == ChatSender.user ? 'user' : 'model';
              return fb_ai.Content(role, [fb_ai.TextPart(m.text)]);
            }).toList(),
          );

      final response = await convo.chatSession!.sendMessage(
        fb_ai.Content.text(augmentedPrompt),
      );

      final reply =
          response.text?.trim() ?? "Sorry, I couldn’t generate a response.";

      convo.messages.add(ChatMessage(sender: ChatSender.bot, text: reply));
    } catch (e) {
      convo.messages.add(
        ChatMessage(sender: ChatSender.bot, text: 'Error: $e'),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// =======================
  /// HELPERS
  /// =======================

  String _generateTitle(String text) {
    final clean = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    return clean.length <= 32 ? clean : '${clean.substring(0, 32)}...';
  }
}
