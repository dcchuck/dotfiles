import AppKit

let iconDirectory = URL(fileURLWithPath: CommandLine.arguments[1]).standardizedFileURL
let mode = CommandLine.arguments[2]
let targets = [
    ("Claude", "anthropic-a-white.icns"),
    ("ChatGPT", "openai-o-white.icns"),
    ("Linear", "linear-l-white.icns"),
]
let roots = [
    FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Applications"),
    URL(fileURLWithPath: "/Applications"),
]
var failed = false
for (name, filename) in targets {
    let iconURL = iconDirectory.appendingPathComponent(filename)
    guard let icon = NSImage(contentsOf: iconURL), icon.isValid else {
        fputs("Cannot load icon: \(iconURL.path)\n", stderr)
        failed = true
        continue
    }
    let apps = roots.map { $0.appendingPathComponent("\(name).app") }
        .filter { FileManager.default.fileExists(atPath: $0.path) }
    if apps.isEmpty {
        print("Skipped \(name): app not installed.")
    }
    for app in apps {
        if mode == "--dry-run" {
            print("Would apply \(filename) to \(app.path)")
            continue
        }
        let restoring = mode == "--restore"
        if NSWorkspace.shared.setIcon(restoring ? nil : icon, forFile: app.path, options: []) {
            print("\(restoring ? "Restored default icon for" : "Applied custom icon to") \(app.path)")
        } else {
            fputs("Failed to change icon: \(app.path). Check app ownership and write permissions. Also enable the app running this command under System Settings > Privacy & Security > App Management, then retry.\n", stderr)
            failed = true
        }
    }
}
exit(failed ? 1 : 0)
