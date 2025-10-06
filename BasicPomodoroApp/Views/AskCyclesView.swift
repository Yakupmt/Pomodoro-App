import SwiftUI

struct AskCyclesView: View {
    let workTime: Int
    let breakTime: Int
    @State var cycles: Int
    var onStart: (Int) -> Void
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 40) {
            Text("Kaç döngü çalışmak istersiniz?")
                .font(.title2)
            
            Stepper("Döngü Sayısı: \(cycles)", value: $cycles, in: 1...20)
                .padding()
            
            Button("Başlat") {
                onStart(cycles)
                dismiss()
            }
            .font(.title2)
            .padding()
            .background(Color.green.opacity(0.7))
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .padding()
    }
}
