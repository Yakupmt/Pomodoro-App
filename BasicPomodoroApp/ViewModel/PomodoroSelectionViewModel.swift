import SwiftUI
import Combine
class PomodoroSelectionViewModel: ObservableObject {
    @Published var timers: [PomodoroTimerModel] = [
        PomodoroTimerModel(workDuration: 30, breakDuration: 10, label: "30/10"),
        PomodoroTimerModel(workDuration: 30, breakDuration: 15, label: "30/15"),
        PomodoroTimerModel(workDuration: 30, breakDuration: 20, label: "30/20"),
        PomodoroTimerModel(workDuration: 40, breakDuration: 10, label: "40/10"),
        PomodoroTimerModel(workDuration: 40, breakDuration: 15, label: "40/15"),
        PomodoroTimerModel(workDuration: 40, breakDuration: 20, label: "40/20"),
        PomodoroTimerModel(workDuration: 45, breakDuration: 10, label: "45/10"),
        PomodoroTimerModel(workDuration: 45, breakDuration: 15, label: "45/15"),
        PomodoroTimerModel(workDuration: 45, breakDuration: 20, label: "45/20"),
        PomodoroTimerModel(workDuration: 50, breakDuration: 10, label: "50/10"),
        PomodoroTimerModel(workDuration: 50, breakDuration: 15, label: "50/15"),
        PomodoroTimerModel(workDuration: 50, breakDuration: 20, label: "50/20"),
        PomodoroTimerModel(workDuration: 60, breakDuration: 10, label: "60/10"),
        PomodoroTimerModel(workDuration: 60, breakDuration: 15, label: "60/15"),
        PomodoroTimerModel(workDuration: 60, breakDuration: 20, label: "60/20")
    ]
}
