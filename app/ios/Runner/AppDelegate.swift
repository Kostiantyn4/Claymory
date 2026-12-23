import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    do {
      try prepareStudioFolder()
    } catch {
      // Наступний запуск спробує знову. Шляхи й дані в журнал не пишемо.
      assertionFailure("Не вдалося підготувати папку майстерні")
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    registerAppSettings(with: engineBridge.applicationRegistrar.messenger())
  }

  /// Відкриває сторінку Claymory в Налаштуваннях, де вмикають камеру.
  private func registerAppSettings(with messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "com.claymory/app_settings",
      binaryMessenger: messenger
    )
    channel.setMethodCallHandler { call, result in
      guard call.method == "open", let url = URL(string: UIApplication.openSettingsURLString)
      else {
        result(FlutterMethodNotImplemented)
        return
      }
      UIApplication.shared.open(url)
      result(nil)
    }
  }

  /// Створює папку для бази, фото й аудіо та виключає її з копії iCloud:
  /// у базі є адреси клієнтів. Позначка діє на весь вміст папки.
  private func prepareStudioFolder() throws {
    let support = try FileManager.default.url(
      for: .applicationSupportDirectory,
      in: .userDomainMask,
      appropriateFor: nil,
      create: true
    )
    var folder = support.appendingPathComponent("studio", isDirectory: true)
    try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)

    var values = URLResourceValues()
    values.isExcludedFromBackup = true
    try folder.setResourceValues(values)
  }
}
