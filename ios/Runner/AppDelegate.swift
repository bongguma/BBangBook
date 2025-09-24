import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    if let controller = window?.rootViewController as? FlutterViewController {
        let flavorChannel = FlutterMethodChannel(
            name: "flavor",
            binaryMessenger: controller.binaryMessenger
        )
        
        flavorChannel.setMethodCallHandler({(call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
            if call.method == "getFlavor" {
                let flavor = Bundle.main.infoDictionary?["APP_FLAVOR"] as? String
                
                result(flavor)
            } else {
                result(FlutterMethodNotImplemented)
            }
        })
    }

      

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
