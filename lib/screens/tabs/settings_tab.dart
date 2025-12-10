import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:provider/provider.dart';
import 'package:tala_ai/providers/auth_provider.dart';

import '../../widgets/texts/footer.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key});

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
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
    final auth = context.read<AuthProvider>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        spacing: 20.0,
        children: [
          buildAppBar(),
          buildBody(),
          buildOptions(),
          Neumorphic(
            style: NeumorphicStyle(
              depth: 5,
              color: Colors.transparent,
              boxShape: NeumorphicBoxShape.roundRect(
                BorderRadius.circular(10.0),
              ),
              intensity: 1,
            ),
            child: Material(
              color: Colors.transparent,
              child: SizedBox(
                height: 60,
                width: double.infinity,
                child: InkWell(
                  onTap: () {
                    auth.signOut();
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10.0,
                    children: [
                      Icon(Icons.exit_to_app_rounded),
                      Text(
                        'Log Out',
                        style: TextStyle(
                          fontFamily: 'Rubik',
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4F200D),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Footer(),
          SizedBox(height: 48),
        ],
      ),
    );
  }

  Neumorphic buildOptions() => Neumorphic(
    style: NeumorphicStyle(
      depth: -5,
      color: Colors.transparent,
      boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(10.0)),
      intensity: 1,
    ),
    child: SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          spacing: 10.0,
          children: [
            OptionItem(
              icon: Icons.person,
              title: 'Profile',
              subTitle: 'Manage your account',
            ),
            OptionItem(
              icon: Icons.notifications,
              title: 'Notifications',
              subTitle: 'Enrollment reminders',
            ),
            OptionItem(
              icon: Icons.language_rounded,
              title: 'Language',
              subTitle: 'English / Tagalog (coming soon)',
            ),
            OptionItem(
              icon: Icons.question_mark,
              title: 'Help & Support',
              subTitle: 'Get human Assistance',
            ),
          ],
        ),
      ),
    ),
  );

  Widget buildBody() {
    return Consumer<AuthProvider>(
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
              height: 206,
              child: const Center(child: CircularProgressIndicator()),
            ),
          );
        }

        final firstName = profile['firstName'] ?? '';
        final lastName = profile['lastName'] ?? '';

        return Neumorphic(
          style: NeumorphicStyle(
            depth: 5,
            color: const Color(0xFFFFD93D),
            boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(10.0)),
          ),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                Neumorphic(
                  style: NeumorphicStyle(
                    depth: 2,
                    color: const Color(0xFFF6F1E9),
                    boxShape: NeumorphicBoxShape.circle(),
                  ),
                  child: SizedBox(
                    height: 100,
                    child: Center(
                      child: Text(
                        firstName.isNotEmpty ? firstName[0].toUpperCase() : '',
                        style: const TextStyle(
                          fontSize: 48,
                          fontFamily: 'Copperplate_Gothic_Bold',
                        ),
                      ),
                    ),
                  ),
                ),
                Text(
                  '$firstName $lastName',
                  style: const TextStyle(
                    fontSize: 24,
                    fontFamily: 'Rubik',
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4F200D),
                  ),
                ),
                Text(
                  "Student ID: N/A",
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily: 'Rubik',
                    color: Color(0xFF4F200D),
                  ),
                ),
                Text(
                  "Unenroll",
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily: 'Rubik',
                    color: Color(0xFF818181),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildAppBar() => Container(
    color: const Color(0xFFF6F1E9),
    height: 80,
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(
            height: 30,
            child: const Text(
              'Settings',
              style: TextStyle(
                color: Color(0xFF4F200D),
                fontFamily: 'Copperplate_Gothic_Bold',
                fontWeight: FontWeight.bold,
                fontSize: 26,
                letterSpacing: 5.0,
              ),
            ),
          ),
          const Text(
            'Manage your preferences',
            style: TextStyle(
              color: Color(0xFF4F200D),
              fontFamily: 'Rubik',
              fontSize: 14,
            ),
          ),
        ],
      ),
    ),
  );
}

class OptionItem extends StatelessWidget {
  const OptionItem({
    super.key,
    this.icon,
    this.title,
    this.subTitle,
    this.onTap,
  });

  final IconData? icon;
  final String? title;
  final String? subTitle;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Neumorphic(
      style: NeumorphicStyle(
        depth: 6,
        color: Colors.transparent,
        boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(10.0)),
        intensity: 1,
      ),
      child: Material(
        color: Colors.white,
        child: InkWell(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20.0),
            child: Row(
              spacing: 10.0,
              children: [
                Icon(icon, size: 40),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 26,
                      child: Text(
                        title ?? '',
                        style: TextStyle(
                          fontFamily: 'Rubik',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 18,
                      child: Text(
                        subTitle ?? '',
                        style: TextStyle(fontFamily: 'Rubik', fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
