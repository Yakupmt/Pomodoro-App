import SwiftUI
import Foundation

struct PomodoroTimerModel: Identifiable {
    let id = UUID()
    let workDuration: Int
    let breakDuration: Int
    let label: String
}
