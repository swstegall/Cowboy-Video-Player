import Logging
import Foundation
import Gtk

class CowboyApplication {
    let logger: Logger = Logger(label: "me.stegall.CowboyVideoPlayer")
    var preferences: Preferences = Preferences.defaultPreferences()

    init() {
        logger.info("CowboyApplication initializing...")
        initializePreferences()
        initializeApplication()
    }

    deinit {
        logger.info("CowboyApplication deinitializing...")
        logger.info("CowboyApplication deinitialized.")
    }

    private func initializePreferences() {
        do {
            logger.info("Loading preferences from preferences.json...")
            preferences = try load(from: URL(fileURLWithPath: "preferences.json"), as: Preferences.self)
        } catch {
            logger.error("Failed to load preferences from preferences.json: \(error)")
            do {
                logger.info("Saving default preferences to preferences.json...")
                try save(preferences, to: URL(fileURLWithPath: "preferences.json"))
            } catch {
                logger.error("Failed to save default preferences to preferences.json: \(error)")
            }
        }
    }

    private func initializeApplication() {
        let status = Application.run(startupHandler: nil) { app in
            let window = ApplicationWindowRef(application: app)
            window.title = "Cowboy Video Player"
            window.setDefaultSize(
                width: self.preferences.windowPreferences.width,
                height: self.preferences.windowPreferences.height
            )
            let label = LabelRef(str: "Hello, SwiftGtk")
            window.set(child: label)
            window.show()
            self.logger.info("CowboyApplication initialized.")
        }

        guard status != nil else {
            self.logger.error("CowboyApplication failed to initialize.")
            return
        }

        guard status == 0 else {
            self.logger.error("CowboyApplication exited with status \(status!).")
            return
        }
    }
}
