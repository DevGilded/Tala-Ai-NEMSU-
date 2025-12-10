import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:provider/provider.dart';
import 'package:tala_ai/providers/auth_provider.dart';
import 'package:tala_ai/widgets/texts/bold_title.dart';
import 'package:tala_ai/widgets/texts/footer.dart';
import 'package:tala_ai/widgets/texts/italic_title.dart';

import '../../widgets/Consumers/welcome_hero.dart';
import '../../widgets/texts/info_title.dart';

class HomeTab extends StatelessWidget {
  final VoidCallback onNextTab;

  const HomeTab({super.key, required this.onNextTab});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          spacing: 10.0,
          children: [
            buildAppBar(),
            Column(
              spacing: 20.0,
              children: [
                WelcomeHero(onNextTab: onNextTab),
                buildTimeline(),
                buildProgress(),
                buildQuickInfo(),
                Footer(),
                SizedBox(height: 48),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildQuickInfo() => Material(
    color: Colors.transparent,
    child: SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10.0,
        children: [
          Neumorphic(
            style: NeumorphicStyle(
              depth: 2,
              color: Colors.transparent,
              boxShape: NeumorphicBoxShape.roundRect(
                BorderRadius.circular(5.0),
              ),
              intensity: 0.8,
            ),
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD93D),
                borderRadius: BorderRadius.circular(5.0),
              ),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontFamily: 'Copperplate_Gothic_Bold',
                    fontSize: 16,
                    // fontWeight: FontWeight.w600,
                    color: Color(0xFF4F200D),
                  ),
                  text: 'Q',
                  children: [
                    TextSpan(text: 'UICK ', style: TextStyle(fontSize: 13)),
                    TextSpan(text: 'I'),
                    TextSpan(text: 'NFO', style: TextStyle(fontSize: 13)),
                  ],
                ),
              ),
            ),
          ),

          Neumorphic(
            style: NeumorphicStyle(
              depth: -6,
              color: Colors.transparent,
              boxShape: NeumorphicBoxShape.roundRect(
                BorderRadius.circular(10.0),
              ),
              intensity: 0.8,
            ),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                spacing: 10.0,
                children: [
                  InfoTitle(
                    label: 'Enrollment Deadline',
                    info: 'June 15, 2024',
                  ),
                  InfoTitle(label: 'Office Hour', info: '8:00 am - 5:00 pm'),
                  InfoTitle(
                    label: 'Contact Info',
                    info: 'facebook@nemse.edu.ph',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget buildProgress() => Neumorphic(
    style: NeumorphicStyle(
      depth: 5,
      color: const Color(0xFFFFD93D),
      boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(10.0)),
      intensity: 1,
    ),
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
      width: double.infinity,
      child: Column(
        spacing: 10.0,
        children: [
          BoldTitle(
            action: [
              Text(
                '50% Complete',
                style: TextStyle(
                  fontFamily: 'Rubik',
                  fontSize: 16,
                  color: const Color(0xFF4F200D),
                ),
              ),
            ],
          ),

          ReadOnlyCheckCircle(),
          ReadOnlyCheckCircle(),
          ReadOnlyCheckCircle(),
          ReadOnlyCheckCircle(),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ButtonStyle(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
              ),
              child: Text(
                'Continue Enrollment',
                style: TextStyle(
                  fontFamily: 'Rubik',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF4F200D),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Material buildTimeline() => Material(
    color: Colors.transparent,
    child: SizedBox(
      width: double.infinity,
      height: 240,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10.0,
        children: [
          Neumorphic(
            style: NeumorphicStyle(
              depth: 2,
              color: Colors.transparent,
              boxShape: NeumorphicBoxShape.roundRect(
                BorderRadius.circular(5.0),
              ),
              intensity: 1,
            ),
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD93D),
                borderRadius: BorderRadius.circular(5.0),
              ),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontFamily: 'Copperplate_Gothic_Bold',
                    fontSize: 16,
                    // fontWeight: FontWeight.w600,
                    color: Color(0xFF4F200D),
                  ),
                  text: 'E',
                  children: [
                    TextSpan(
                      text: 'NROLLMENT ',
                      style: TextStyle(fontSize: 13),
                    ),
                    TextSpan(text: 'T'),
                    TextSpan(text: 'IMELINE', style: TextStyle(fontSize: 13)),
                  ],
                ),
              ),
            ),
          ),
          Neumorphic(
            style: NeumorphicStyle(
              depth: -6,
              color: Colors.transparent,
              boxShape: NeumorphicBoxShape.roundRect(
                BorderRadius.circular(10.0),
              ),
              intensity: 1,
            ),
            child: Container(
              decoration: BoxDecoration(color: Colors.transparent),
              height: 200,
              width: double.infinity,
              child: Stack(
                children: [
                  ListView(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        height: 60,
                        width: double.infinity,
                        color: Colors.red,
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        height: 60,
                        width: double.infinity,
                        color: Colors.red,
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        height: 60,
                        width: double.infinity,
                        color: Colors.red,
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        height: 60,
                        width: double.infinity,
                        color: Colors.red,
                      ),
                      Container(
                        height: 60,
                        width: double.infinity,
                        color: Colors.red,
                      ),
                    ],
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFFF6F1E9),
                            Color(0xFFF6F1E9).withAlpha(0),
                          ],
                          stops: [0.2, 1.0],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Color(0xFFF6F1E9),
                            Color(0xFFF6F1E9).withAlpha(0),
                          ],
                          stops: [0.2, 1.0],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget buildHero() {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        final profile = auth.profile;

        final firstName = profile?['firstName'].toString().split(' ')[0] ?? '';

        return Material(
          color: const Color(0xFFFFD93D), // or same color as container
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            onTap: onNextTab,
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
                            onPressed: onNextTab,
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
    );
  }

  Widget buildAppBar() => Container(
    color: const Color(0xFFF6F1E9),
    height: 60,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 10.0,
      children: [
        Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Color(0xFF4F200D).withValues(alpha: 0.15),
                offset: Offset(0, 2),
                blurRadius: 32,
              ),
            ],
          ),
          child: Image.asset(
            'assets/images/tala_ai_logo_colored.png',
            height: 40,
          ),
        ),

        const Text(
          'HELLO!',
          style: TextStyle(
            color: Color(0xFFFF9A01),
            fontFamily: 'Copperplate_Gothic_Bold',
            fontWeight: FontWeight.bold,
            fontSize: 26,
            letterSpacing: 5.0,
            shadows: [
              Shadow(
                offset: Offset(0, 2),
                blurRadius: 16,
                color: Colors.black26,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class ReadOnlyCheckCircle extends StatelessWidget {
  const ReadOnlyCheckCircle({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10.0,
      children: [
        Icon(
          Icons.check_circle_outline_outlined,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF4F200D),
        ),
        Text(
          'Submit Requirements',
          style: TextStyle(
            fontFamily: 'Rubik',
            fontSize: 18,
            color: const Color(0xFF4F200D),
          ),
        ),
      ],
    );
  }
}
