import SwiftUI

struct PomodoroSelectionView: View {
    @StateObject var viewModel = PomodoroSelectionViewModel()
    @ObservedObject var timerData: TimerData
    var switchToTimerTab: () -> Void
    
    @State private var showAskCycles = false
    @State private var selectedWorkTime = 30
    @State private var selectedBreakTime = 10
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Pomodoro Sürelerini Seçin")
                .font(.title2)
                .bold()
            
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 20) {
                ForEach(viewModel.timers) { timer in
                    Button(action: {
                        selectedWorkTime = timer.workDuration
                        selectedBreakTime = timer.breakDuration
                        showAskCycles = true
                    }) {
                        Text(timer.label)
                            .frame(width: 100, height: 50)
                            .background(Color.blue.opacity(0.7))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                }
            }
        }
        .padding()
        .sheet(isPresented: $showAskCycles) {
            AskCyclesView(workTime: selectedWorkTime, breakTime: selectedBreakTime, cycles: timerData.cycles) { chosenCycles in
                timerData.workTime = selectedWorkTime
                timerData.breakTime = selectedBreakTime
                timerData.cycles = chosenCycles
                
                switchToTimerTab()
            }
        }
    }
}
