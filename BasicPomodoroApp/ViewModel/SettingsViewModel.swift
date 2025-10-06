import SwiftUI
import Combine

class SettingsViewModel: ObservableObject {
    @ObservedObject var themeManager: ThemeManager
    
    @AppStorage("useMinutes") var useMinutes: Bool = true
    
    init(themeManager: ThemeManager) {
        self.themeManager = themeManager
    }
    
    func toggleDarkMode() {
        themeManager.isDarkMode.toggle()
    }
    
    func toggleTimeUnit() {
        useMinutes.toggle()
    }
}
