import AppKit
import SwiftUI

@main
struct DiscordAppleMusicApp: App {
    @NSApplicationDelegateAdaptor private var delegate: AppDelegate
    // Not @State: SwiftUI's macro plugin ships only with Xcode, and the App is created once anyway.
    private let controller = AgentController()
    private let updater = UpdateController()
    private let tabs = TabSelection()

    var body: some Scene {
        Window("Discord Apple Music", id: "main") {
            ContentView(controller: controller, updater: updater, tabs: tabs)
        }
        .windowResizability(.contentSize)
        .commands {
            CommandGroup(after: .appInfo) {
                Button("Check for Updates…") {
                    tabs.select(.about)
                    Task { await updater.check() }
                }
            }
        }
    }
}

/// A regular app (no menu bar item): closing the window quits it.
/// The presence keeps running because the background agent is a separate process.
final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
}
