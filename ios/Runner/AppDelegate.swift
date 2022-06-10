import UIKit
import Flutter
import RangersAppLog

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        GeneratedPluginRegistrant.register(with: self)
        // 插件注册（屏幕旋转插件）
        FlutterIOSDevicePlugin.register(with: self.registrar(forPlugin: "FlutterIOSDevicePlugin")!);
        // 插件注册（获取开机时长插件）
        FlutterSystemUptimePlugin.register(with: self.registrar(forPlugin: "FlutterSystemUptimePlugin")!);
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
    override func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        return .portrait;
    }
    
    override func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        // 参数APPID: 参考2.1节获取
        if(BDAutoTrackSchemeHandler.shared().handle(url, appID: "340133", scene: nil)) {
           return true
        }
        return false
    }
}
