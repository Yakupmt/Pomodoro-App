import SwiftUI
import Combine

class TimerData: ObservableObject {
    @Published var workTime: Int = 30
    @Published var breakTime: Int = 10
    @Published var cycles: Int = 4
}
