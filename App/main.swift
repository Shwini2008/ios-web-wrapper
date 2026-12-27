import UIKit
import WebKit

// A minimal WKWebView shell. It loads the game and nothing else.
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        let window = UIWindow(frame: UIScreen.main.bounds)
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []

        let web = WKWebView(frame: window.bounds, configuration: config)
        web.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        web.scrollView.isScrollEnabled = false
        web.scrollView.bounces = false
        web.isOpaque = false
        web.backgroundColor = UIColor(red: 5.0/255.0, green: 6.0/255.0, blue: 15.0/255.0, alpha: 1.0)

        if let url = URL(string: "https://shwini2008.github.io/night-gift/") {
            web.load(URLRequest(url: url))
        }

        let vc = UIViewController()
        vc.view.backgroundColor = .black
        vc.view.addSubview(web)

        window.rootViewController = vc
        window.makeKeyAndVisible()
        self.window = window
        return true
    }
}

UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil, NSStringFromClass(AppDelegate.self))
