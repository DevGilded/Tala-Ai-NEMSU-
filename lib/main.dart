import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tala_ai/providers/auth_provider.dart';
import 'package:tala_ai/providers/gemini.dart';
import 'package:tala_ai/screens/router.dart';
import 'package:tala_ai/screens/landing_screen.dart';
import 'package:tala_ai/screens/starting_screen.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:camera/camera.dart';

late List<CameraDescription> cameras;

void main() async {
  // This ensures that the native splash screen is shown while the app initializes.
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  cameras = await availableCameras();

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await Firebase.initializeApp();
  // await FirebaseAppCheck.instance.activate(
  //   providerAndroid: kDebugMode ? AndroidDebugProvider() : AndroidProvider.playIntegrity,
  //   providerApple: kDebugMode
  //       ? AppleDebugProvider()
  //       : AppleProvider.appAttest,
  // );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => GeminiProvider()), // ✅ ADD THIS
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // We run the initialization here because it has a valid BuildContext.
    if (!_initialized) {
      _initialized = true;
      initializeApp();
    }
  }

  Future<void> initializeApp() async {
    // Pre-cache the main logo image. This loads it into memory so it appears instantly.
    await precacheImage(
      const AssetImage("assets/images/tala_ai_logo_colored.png"),
      context,
    );

    // You can pre-cache other important assets (images, etc.) here.

    // Once all assets are loaded, remove the native splash screen.
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: MaterialApp(
        title: 'TalaAi',
        theme: ThemeData(primarySwatch: Colors.yellow),
        debugShowCheckedModeBanner: false,
        home: const AuthWrapper(),
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return SafeArea(
      top: false,
      child: StreamBuilder(
        stream: authProvider.userStream,
        builder: (context, snapshot) {
          if (snapshot.data == null) {
            return const StartingScreen(); // User is logged out
          } else {
            return const LandingScreen(); // User is logged in
          }
        },
      ),
    );
  }
}
