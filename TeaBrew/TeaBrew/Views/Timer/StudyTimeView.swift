//
//  TimerView.swift
//  TeaBrew
//
//  Created by anshu Li on 18/07/25.
//

import SwiftUI
import UserNotifications

/// Study Time View
///
///See the condition to show the ``SuccessView`` and `` FailureView``
///
///Notification
struct StudyTimeView: View {
    
    @ObservedObject var viewModel: CoredataViewModel
    
    /// Shared timer state, so a running session isn't lost when this view is recreated
    @ObservedObject var timerService: TimerService
    
    @Binding var selectedTea: Int
    @Binding var selectedStudyTime: Double
    /// Shows the failure page (owned by TimerView, which also shows the success page)
    @Binding var isFailure: Bool
    
    /// Current time, updated every tick to refresh the countdown text
    @State private var now: Date = .now
    @State private var showingEditTimeSheet: Bool = false
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    
    var body: some View {
        VStack{
            if selectedTea == 0{
                Image("timerTea")
                    .padding()
            }else if selectedTea == 1{
                Image("blackTea")
                    .padding()
            }else{
                Image("whiteTea")
                    .padding()
            }
            // Show the remaining time while running, otherwise the selected duration
            Text(timeString(from: Int(timerService.remainingTime(.study, now: now) ?? selectedStudyTime)))
                .foregroundStyle(.text2)
                .font(.largeTitle)
                .onReceive(timer) { time in
                    // Only refreshes the text; TimerView handles the end of the session
                    now = time
                }
            
            Button(action: {
                if timerService.isRunning(.study){
                    cancelStudy()
                }else{
                    // TimerService saves the end date and schedules the notification
                    timerService.start(.study, duration: selectedStudyTime, teaName: TeaKind(index: selectedTea).name)
                }
            }, label: {
                Text( timerService.isRunning(.study) ? "Cancel" : "Start")
                    .bold()
                    .padding()
                    .foregroundStyle(.white)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .frame(width: 150, height: 50)
                            .foregroundStyle( timerService.isRunning(.study) ? .tea1 : .text1)
                    )
            })
            // Can't start studying while the rest timer is running
            .disabled(timerService.isRunning(.rest))
            .opacity(timerService.isRunning(.rest) ? 0.4 : 1)
            
            // Explain why the Start button is disabled
            if timerService.isRunning(.rest){
                Text("Rest time is running. Finish or cancel it first.")
                    .font(.footnote)
                    .foregroundStyle(.text2)
                    .padding(.top, 4)
            }
            
        }
        .onAppear(){
            viewModel.getCoins()
        }
    }
    
    
    // MARK: - Session results
    
    /// Called when the user cancels a running session: saves a failed pomodoro
    private func cancelStudy() {
        let duration = timerService.duration(.study) ?? selectedStudyTime
        timerService.stop(.study)
        
        // Saves a failed pomodoro (no coins)
        viewModel.recordStudySession(duration: duration, isDone: false)
        isFailure = true
    }

}

#Preview("Study - idle") {
    StudyTimeView(viewModel: .preview(), timerService: .preview(),
                  selectedTea: .constant(0), selectedStudyTime: .constant(1500), isFailure: .constant(false))
        .background(Color.background)
}

#Preview("Study - running") {
    StudyTimeView(viewModel: .preview(), timerService: .preview(running: .study),
                  selectedTea: .constant(1), selectedStudyTime: .constant(1500), isFailure: .constant(false))
        .background(Color.background)
}

#Preview("Study - blocked by rest") {
    // Start is disabled while the rest timer runs
    StudyTimeView(viewModel: .preview(), timerService: .preview(running: .rest),
                  selectedTea: .constant(2), selectedStudyTime: .constant(1500), isFailure: .constant(false))
        .background(Color.background)
}
