import Cocoa
import WebKit

final class AppDelegate: NSObject, NSApplicationDelegate, WKScriptMessageHandler {
    var window: NSWindow!
    func applicationDidFinishLaunching(_ notification: Notification) {
        guard let file = Bundle.main.url(forResource: "index", withExtension: "html") else {
            let alert = NSAlert(); alert.messageText = "Animation file missing"; alert.runModal(); NSApp.terminate(nil); return
        }
        let config = WKWebViewConfiguration()
        config.userContentController.add(self, name: "toggleFullscreen")
        let view = WKWebView(frame: .zero, configuration: config)
        window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1200, height: 800), styleMask: [.titled, .closable, .miniaturizable, .resizable], backing: .buffered, defer: false)
        window.title = "A little place for us"
        window.minSize = NSSize(width: 480, height: 360)
        window.collectionBehavior = [.fullScreenPrimary]
        window.contentView = view
        window.center()
        view.loadFileURL(file, allowingReadAccessTo: file.deletingLastPathComponent())
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        if message.name == "toggleFullscreen" { window?.toggleFullScreen(nil) }
    }
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
}
let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.regular)
let menu = NSMenu()
let item = NSMenuItem(); menu.addItem(item)
let submenu = NSMenu(); submenu.addItem(withTitle: "Quit A little place for us", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"); item.submenu = submenu
app.mainMenu = menu
app.run()
