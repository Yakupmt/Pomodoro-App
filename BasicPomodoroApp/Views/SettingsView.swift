import SwiftUI

struct SettingsView: View {
    @StateObject var viewModel: SettingsViewModel
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Tema")) {
                    Toggle("Karanlık Mod", isOn: $viewModel.themeManager.isDarkMode)
                }
                
                Section(header: Text("Zaman Birimi")) {
                    Toggle("Dakika / Saniye", isOn: $viewModel.useMinutes)
                }
            }
            .navigationTitle("Ayarlar")
        }
    }
}

#Preview {
    SettingsView(viewModel: SettingsViewModel(themeManager: ThemeManager()))
}
