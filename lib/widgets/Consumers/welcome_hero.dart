import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../texts/italic_title.dart';

class WelcomeHero extends StatefulWidget {
  const WelcomeHero({super.key, this.onNextTab});

  final Function()? onNextTab;

  @override
  State<WelcomeHero> createState() => _WelcomeHeroState();
}

class _WelcomeHeroState extends State<WelcomeHero> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<AuthProvider>();
      final user = auth.user;
      if (user != null) {
        auth.loadUserProfile(user.uid);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Neumorphic(
      style: NeumorphicStyle(
        depth: 5,
        color: Colors.transparent,
        boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(10.0)),
        intensity: 0.8,
      ),
      child: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          final profile = auth.profile;

          if (profile == null) {
            return Neumorphic(
              style: NeumorphicStyle(
                depth: 5,
                color: const Color(0xFFFFD93D),
                boxShape: NeumorphicBoxShape.roundRect(
                  BorderRadius.circular(10.0),
                ),
              ),
              child: SizedBox(
                height: 165,
                child: const Center(child: CircularProgressIndicator()),
              ),
            );
          }

          final firstName = profile['firstName'].toString().split(' ')[0];

          return Material(
            color: const Color(0xFFFFD93D), // or same color as container
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              onTap: widget.onNextTab,
              borderRadius: BorderRadius.circular(10),
              splashColor: const Color(0xFF4F200D).withValues(alpha: 0.25),
              child: Container(
                padding: const EdgeInsets.only(
                  left: 20.0,
                  right: 20.0,
                  bottom: 20.0,
                  top: 10.0,
                ),
                width: double.infinity,
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ItalicTitle(
                          title: "Kamusta, $firstName 👋",
                          action: [
                            IconButton(
                              onPressed: widget.onNextTab,
                              icon: const Icon(
                                Icons.arrow_forward_ios_rounded,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontFamily: 'Rubik',
                              fontSize: 16,
                              color: Color(0xFF818181),
                            ),
                            text: "Welcome to ",
                            children: [
                              TextSpan(
                                text: "TalaAI! ",
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              TextSpan(text: "Let's start your "),
                              TextSpan(
                                text: "NEMSU ",
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              TextSpan(text: "enrollment journey together."),
                            ],
                          ),
                        ),

                        Container(
                          margin: const EdgeInsets.only(top: 14.0),
                          padding: const EdgeInsets.all(5.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Text(
                            "Gymnasium - 23M",
                            style: TextStyle(
                              color: Color(0xFF4F200D),
                              fontFamily: 'Copperplate_Gothic_Bold',
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
