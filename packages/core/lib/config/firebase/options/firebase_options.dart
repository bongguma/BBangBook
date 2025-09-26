import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

import '../../flavor/environment.dart';
import 'firebase_options_dev.dart' as dev;
import 'firebase_options_prod.dart' as prod;

/// 환경에 따른 Firebase 옵션 제공
///
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Firebase options have not been configured for web',
      );
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return Environment.instance.isDev ? dev.android : prod.android;
      case TargetPlatform.iOS:
        return Environment.instance.isDev ? dev.ios : prod.ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'Firebase options have not been configured for macOS',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'Firebase options have not been configured for windows',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'Firebase options have not been configured for linux',
        );
      default:
        throw UnsupportedError(
          'Firebase options are not supported for this platform.',
        );
    }
  }
}
