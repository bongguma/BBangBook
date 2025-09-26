import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

/// Dev 환경용 Firebase 옵션 상수들
const FirebaseOptions android = FirebaseOptions(
  apiKey: 'AIzaSyCc9zpUSkXWgb7Kv_Xib2Y6AOm5TS-Q3hg',
  appId: '1:459779157563:android:a3f13d32baf7e6f1c7b61e',
  messagingSenderId: '459779157563',
  projectId: 'bbangbook-d0f10',
  storageBucket: 'bbangbook-d0f10.firebasestorage.app',
);

const FirebaseOptions ios = FirebaseOptions(
  apiKey: 'AIzaSyAoHiEaCIp5TyCLfrV3QgrGanP9oKtI2Qw',
  appId: '1:459779157563:ios:62c0741a2082c2c3c7b61e',
  messagingSenderId: '459779157563',
  projectId: 'bbangbook-d0f10',
  storageBucket: 'bbangbook-d0f10.firebasestorage.app',
  iosBundleId: 'com.example.testProject.dev',
);
