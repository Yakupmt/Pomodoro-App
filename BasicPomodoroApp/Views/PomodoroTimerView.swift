import SwiftUI

struct PomodoroTimerView: View {
    @ObservedObject var timerData: TimerData
    @StateObject var viewModel: PomodoroTimerViewModel
    
    init(timerData: TimerData) {
        self.timerData = timerData
        _viewModel = StateObject(wrappedValue: PomodoroTimerViewModel(
            workTime: timerData.workTime,
            breakTime: timerData.breakTime,
            cycles: timerData.cycles
        ))
    }
    
    var body: some View {
        VStack(spacing: 40) {
            Text(viewModel.isWorking ? "Çalışma Zamanı" : "Mola Zamanı")
                .font(.largeTitle)
                .bold()
            
            Text(formatTime(viewModel.timeRemaining))
                .font(.system(size: 60, weight: .bold, design: .monospaced))
            
            HStack(spacing: 20) {
                Button("Başlat") { viewModel.startTimer() }
                    .padding()
                    .background(Color.green.opacity(0.7))
                    .foregroundColor(.white)
                    .cornerRadius(10)
                
                Button("Durdur") { viewModel.stopTimer() }
                    .padding()
                    .background(Color.red.opacity(0.7))
                    .foregroundColor(.white)
                    .cornerRadius(10)
                
                Button("Sıfırla") {
                    viewModel.stopTimer()
                    viewModel.resetTimer(
                        workTime: timerData.workTime,
                        breakTime: timerData.breakTime,
                        cycles: timerData.cycles
                    )
                }
                .padding()
                .background(Color.orange.opacity(0.7))
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            
            Text("Kalan Döngü: \(viewModel.cycles)")
                .font(.title3)
        }
        .padding()
        .onChange(of: timerData.workTime) { newValue in
            viewModel.workTime = newValue * 60
            viewModel.timeRemaining = newValue * 60
        }
        .onChange(of: timerData.breakTime) { newValue in
            viewModel.breakTime = newValue * 60
        }
        .onChange(of: timerData.cycles) { newValue in
            viewModel.cycles = newValue
        }
    }
    
    func formatTime(_ totalSeconds: Int) -> String {
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
