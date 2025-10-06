import SwiftUI
import Combine

struct ContentView: View {
    @State private var selectedTab = 0
    @StateObject var timerData = TimerData()
    @StateObject var themeManager = ThemeManager()
    
    var body: some View {
        TabView(selection: $selectedTab) {
            PomodoroSelectionView(timerData: timerData, switchToTimerTab: {
                selectedTab = 1
            })
            .tabItem {
                Label("Ana Ekran", systemImage: "square.grid.2x2")
            }
            .tag(0)
            
            PomodoroTimerView(timerData: timerData)
                .tabItem {
                    Label("Sayaç", systemImage: "timer")
                }
                .tag(1)
            
            SettingsView(viewModel: SettingsViewModel(themeManager: themeManager))
                .tabItem {
                    Label("Ayarlar", systemImage: "gearshape")
                }
                .tag(2)
        }
        .preferredColorScheme(themeManager.isDarkMode ? .dark : .light)
        .environmentObject(themeManager)
    }
}

#Preview {
    ContentView()
}
