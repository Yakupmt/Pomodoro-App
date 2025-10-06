import SwiftUI
import Foundation
import Combine

class TimerManager: ObservableObject {
    @Published var secondsRemaining: Int = 0
    var timer: Timer?
    
    func start(seconds: Int, completion: @escaping () -> Void) {
        stop()
        secondsRemaining = seconds
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if self.secondsRemaining > 0 {
                self.secondsRemaining -= 1
            } else {
                self.stop()
                completion()
            }
        }
    }
    
    func stop() {
        timer?.invalidate()
        timer = nil
    }
}
