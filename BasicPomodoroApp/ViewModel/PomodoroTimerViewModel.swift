import SwiftUI
import Combine

class PomodoroTimerViewModel: ObservableObject {
    @Published var workTime: Int
    @Published var breakTime: Int
    @Published var cycles: Int
    @Published var timeRemaining: Int
    @Published var isWorking = true
    
    var timer: Timer?
    
    init(workTime: Int, breakTime: Int, cycles: Int) {
        self.workTime = workTime * 60
        self.breakTime = breakTime * 60
        self.cycles = cycles
        self.timeRemaining = workTime * 60
    }
    
    func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            self.tick()
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    func tick() {
        if timeRemaining > 0 {
            timeRemaining -= 1
        } else {
            if isWorking {
                timeRemaining = breakTime
                isWorking = false
            } else {
                cycles -= 1
                if cycles > 0 {
                    timeRemaining = workTime
                    isWorking = true
                } else {
                    stopTimer()
                }
            }
        }
    }
    
    func resetTimer(workTime: Int, breakTime: Int, cycles: Int) {
        stopTimer()
        self.workTime = workTime * 60
        self.breakTime = breakTime * 60
        self.cycles = cycles
        self.timeRemaining = workTime * 60
        self.isWorking = true
    }
}
