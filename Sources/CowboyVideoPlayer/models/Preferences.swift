struct Preferences: Codable {
    let windowPreferences: WindowPreferences

    static func defaultPreferences() -> Preferences {
        return Preferences(
            windowPreferences: WindowPreferences(
                width: 800,
                height: 600,
                isMaximized: false
            )
        )
    }
}
