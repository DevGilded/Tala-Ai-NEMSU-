import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/foundation.dart';

Future<void> initGoogleMaps() async {
  if (defaultTargetPlatform == TargetPlatform.android) {
    final apiKey = await getGoogleMapsApiKey();
    // Set the API key at runtime
    // GoogleMapsFlutterPlatform.instance
    //     .setApiKey(apiKey); // Requires latest google_maps_flutter >= 2.2.0
  }
}

Future<String> getGoogleMapsApiKey() async {
  final remoteConfig = FirebaseRemoteConfig.instance;

  await remoteConfig.setConfigSettings(
    RemoteConfigSettings(
      fetchTimeout: const Duration(seconds: 10),
      minimumFetchInterval: const Duration(hours: 1),
    ),
  );

  await remoteConfig.fetchAndActivate();

  return remoteConfig.getString('google_maps_api_key');
}
