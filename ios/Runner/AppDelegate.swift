import UserNotifications
import Flutter
import UIKit

#if REMLINGO_LOCAL_DEBUG
import FirebaseAppCheck
import FirebaseCore

// FlutterFire may request a token before Dart has supplied the local debug value.
// Queue only the initial requests and let Firebase's own debug provider attest.
private final class RemlingoDebugFactory: NSObject, AppCheckProviderFactory {
  static let shared = RemlingoDebugFactory()
  private let ready = DispatchGroup()
  private var received = false

  override init() {
    super.init()
    ready.enter()
    DispatchQueue.main.asyncAfter(deadline: .now() + 20) { [weak self] in
      self?.start(nil)
    }
  }

  func start(_ token: String?) {
    guard !received else { return }
    received = true
    if let token = token, !token.isEmpty {
      setenv("FIRAAppCheckDebugToken", token, 1)
    }
    ready.leave()
  }

  func createProvider(with app: FirebaseApp) -> (any AppCheckProvider)? {
    return RemlingoDebugProvider(app: app, ready: ready)
  }
}

private final class RemlingoDebugProvider: NSObject, AppCheckProvider {
  private weak var app: FirebaseApp?
  private let ready: DispatchGroup
  private var provider: (any AppCheckProvider)?

  init(app: FirebaseApp, ready: DispatchGroup) {
    self.app = app
    self.ready = ready
    super.init()
  }

  func getToken(completion handler: @escaping (AppCheckToken?, Error?) -> Void) {
    ready.notify(queue: .main) { [self] in
      if provider == nil, let app = app {
        provider = AppCheckDebugProvider(app: app)
      }
      guard let source = provider else {
        handler(nil, NSError(domain: "RemlingoAppCheck", code: 1))
        return
      }
      source.getToken(completion: handler)
    }
  }
}
#endif

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    #if REMLINGO_LOCAL_DEBUG
    if FirebaseApp.app() == nil,
       let path = Bundle.main.path(forResource: "GoogleService-Info", ofType: "plist"),
       let options = FirebaseOptions(contentsOfFile: path) {
      AppCheck.setAppCheckProviderFactory(RemlingoDebugFactory.shared)
      FirebaseApp.configure(options: options)
    }
    #endif
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    #if REMLINGO_LOCAL_DEBUG
    let debugRegistrar: FlutterPluginRegistrar? = engineBridge.pluginRegistry.registrar(forPlugin: "RemlingoDebugBootstrap")
    if let debugRegistrar = debugRegistrar {
      let bridge = FlutterMethodChannel(name: "remlingo/debug-bootstrap", binaryMessenger: debugRegistrar.messenger())
      bridge.setMethodCallHandler { call, reply in
        guard call.method == "ready" else { reply(FlutterMethodNotImplemented); return }
        RemlingoDebugFactory.shared.start(call.arguments as? String)
        reply(true)
      }
    }
    #endif
    let registrar: FlutterPluginRegistrar? = engineBridge.pluginRegistry.registrar(forPlugin: "RemlingoReminder")
    if let registrar = registrar {
      let channel = FlutterMethodChannel(name: "remlingo/reminders", binaryMessenger: registrar.messenger())
      channel.setMethodCallHandler { call, reply in
        let center = UNUserNotificationCenter.current()
        if call.method == "allow" {
          center.requestAuthorization(options: [.alert, .sound]) { ok, _ in
            DispatchQueue.main.async { reply(ok) }
          }
          return
        }
        guard call.method == "plan", let args = call.arguments as? [String: Any],
              let code = args["code"] as? String, let title = args["title"] as? String,
              let dates = args["dates"] as? [NSNumber] else {
          reply(FlutterMethodNotImplemented)
          return
        }
        let ids = (0..<7).map { "remlingo.review." + code + "." + String($0) }
        center.removePendingNotificationRequests(withIdentifiers: ids)
        center.removeDeliveredNotifications(withIdentifiers: ids)
        let group = DispatchGroup()
        var success = true
        for (i, ms) in dates.prefix(7).enumerated() {
          let interval = Date(timeIntervalSince1970: ms.doubleValue / 1000).timeIntervalSinceNow
          guard interval > 0 else { continue }
          let content = UNMutableNotificationContent()
          content.title = "Remlingo • " + title
          content.body = "Kısa bir tekrar zamanı. Kartlarına göz atmak ister misin?"
          content.sound = .default
          let trigger = UNTimeIntervalNotificationTrigger(timeInterval: max(1,interval), repeats: false)
          group.enter()
          center.add(UNNotificationRequest(identifier: ids[i], content: content, trigger: trigger)) { error in
            DispatchQueue.main.async {
              if error != nil { success = false }
              group.leave()
            }
          }
        }
        group.notify(queue: .main) { reply(success) }
      }
    }
  }
}
