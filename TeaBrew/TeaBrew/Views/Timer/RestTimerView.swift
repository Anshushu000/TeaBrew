//
//  RestTimerView.swift
//  TeaBrew
//
//  Created by anshu Li on 22/07/25.
//

import SwiftUI
/// Rest Timer View
struct RestTimerView: View {
    
    /// Shared timer state, so a running rest isn't lost when this view is recreated
    @ObservedObject var timerService: TimerService
    
    /// Current time, updated every tick to refresh the countdown text
    @State private var now: Date = .now
    /// timer with 1 seconds
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    @State private var showingEditTimeSheet: Bool = false
    
    //Binding Atributes
    @Binding var selectedTea: Int
    @Binding var selectedRestTime: Double
    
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
            // Label for the long rest at the end of a cycle
            if timerService.isLongRestDue {
                Text("Long Rest")
                    .font(.headline)
                    .foregroundStyle(.leaf)
            }
            
            // Show the remaining time while running, otherwise the rest length that will be used
            Text(timeString(from: Int(timerService.remainingTime(.rest, now: now) ?? timerService.restDuration(shortRest: selectedRestTime))))
                .foregroundStyle(.text2)
                .font(.largeTitle)
            //Countdown Timer
                .onReceive(timer) { time in
                    // Only refreshes the text; TimerView handles the end of the rest
                    now = time
                }
            
            
            Button(action: {
                if timerService.isRunning(.rest){
                    // Cancelling a long rest also restarts the cycle
                    timerService.endRest()
                }else{
                    // TimerService saves the end date and schedules the notification.
                    // Uses the long rest length when it's due.
                    timerService.start(.rest, duration: timerService.restDuration(shortRest: selectedRestTime), teaName: TeaKind(index: selectedTea).name)
                }
            }, label: {
                Text( timerService.isRunning(.rest) ? "Cancel" : "Start")
                    .bold()
                    .padding()
                    .foregroundStyle(.white)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .frame(width: 150, height: 50)
                            .foregroundStyle( timerService.isRunning(.rest) ? .tea1 : .text1)
                    )
            })
            // Can't start resting while the study timer is running
            .disabled(timerService.isRunning(.study))
            .opacity(timerService.isRunning(.study) ? 0.4 : 1)
            
            // Explain why the Start button is disabled
            if timerService.isRunning(.study){
                Text("Study time is running. Finish or cancel it first.")
                    .font(.footnote)
                    .foregroundStyle(.text2)
                    .padding(.top, 4)
            }
            
        }
        
    }
}


#Preview("Rest - idle") {
    RestTimerView(timerService: .preview(), selectedTea: .constant(0), selectedRestTime: .constant(300))
        .background(Color.background)
}

#Preview("Rest - long rest due") {
    // After 4 completed study sessions the next rest is a long rest
    RestTimerView(timerService: .preview(completedStudies: 4), selectedTea: .constant(0), selectedRestTime: .constant(300))
        .background(Color.background)
}

#Preview("Rest - running") {
    RestTimerView(timerService: .preview(running: .rest), selectedTea: .constant(0), selectedRestTime: .constant(300))
        .background(Color.background)
}
