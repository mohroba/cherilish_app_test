import UIKit
import Flutter
import Firebase
import WebKit

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate, WKNavigationDelegate, WKUIDelegate {

    var webView: WKWebView!

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        FirebaseApp.configure() // add this before the code below
        GeneratedPluginRegistrant.register(with: self)

        // Initialize WKWebView
        let config = WKWebViewConfiguration()
        webView = WKWebView(frame: UIScreen.main.bounds, configuration: config)
        webView.uiDelegate = self // Assign WKUIDelegate
        webView.navigationDelegate = self
        webView.allowsBackForwardNavigationGestures = true
        webView.allowsLinkPreview = true

        // Add your WKWebView as a subview or present it as needed
        // Example: self.window?.rootViewController?.view.addSubview(webView)

        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}

