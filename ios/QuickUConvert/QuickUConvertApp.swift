import SwiftUI

let appName = "Quick UConvert"

@main
struct QuickUConvertApp: App {
    @StateObject private var settings = SettingsStore()

    var body: some Scene {
        WindowGroup {
            QuickUConvertTheme(themeMode: settings.themeMode, primaryColor: settings.primaryColor) {
                ContentView(settings: settings)
            }
        }
    }
}
