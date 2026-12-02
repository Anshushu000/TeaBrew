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
    @ObservedObject var timerManager: TimerManager
    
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
            Text(timeString(from: Int(timerManager.remainingTime(.rest, now: now) ?? selectedRestTime)))
                .foregroundStyle(.text2)
                .font(.largeTitle)
            //Countdown Timer
                .onReceive(timer) { time in
                    now = time
                    // Rest is over (also when it ended while the app was in the background)
                    if timerManager.remainingTime(.rest, now: time) == 0 {
                        timerManager.stop(.rest)
                    }
                }
            
            
            Button(action: {
                if timerManager.isRunning(.rest){
                    timerManager.stop(.rest)
                }else{
                    // TimerManager saves the end date and schedules the notification
                    timerManager.start(.rest, duration: selectedRestTime)
                }
            }, label: {
                Text( timerManager.isRunning(.rest) ? "Cancel" : "Start")
                    .bold()
                    .padding()
                    .foregroundStyle(.white)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .frame(width: 150, height: 50)
                            .foregroundStyle( timerManager.isRunning(.rest) ? .tea1 : .text1)
                    )
            })
            // Can't start resting while the study timer is running
            .disabled(timerManager.isRunning(.study))
            .opacity(timerManager.isRunning(.study) ? 0.4 : 1)
            
            // Explain why the Start button is disabled
            if timerManager.isRunning(.study){
                Text("Study time is running. Finish or cancel it first.")
                    .font(.footnote)
                    .foregroundStyle(.text2)
                    .padding(.top, 4)
            }
            
        }
        
        .onAppear(){
            //Notification Authorization
            UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]){
                sucess, error in
                if sucess{
                    print("Permission approved")
                }else if let error = error {
                    print(error.localizedDescription)
                }
            }
        }
        
    }
}


//#Preview {
//    RestTimerView()
//}
