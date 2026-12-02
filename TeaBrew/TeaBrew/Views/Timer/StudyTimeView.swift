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
    @ObservedObject var timerManager: TimerManager
    
    @Binding var selectedTea: Int
    @Binding var selectedStudyTime: Double
    
    /// Current time, updated every tick to refresh the countdown text
    @State private var now: Date = .now
    @State private var showingEditTimeSheet: Bool = false
    @State private var isSuccess: Bool = false
    @State private var isFailure: Bool = false
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    
    var body: some View {
        if isSuccess{
            VStack{
                SuccessView()
                Button(action: {
                    isSuccess.toggle()
                }, label: {
                    BackComponent()
                })
            }
            .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
            .background(Color.background)
        }else if isFailure{
            VStack{
                FailureView()
                Button(action: {
                    isFailure.toggle()
                }, label: {
                    BackComponent()
                })
            }
            .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
            .background(Color.failure)
        }else{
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
                Text(timeString(from: Int(timerManager.remainingTime(.study, now: now) ?? selectedStudyTime)))
                    .foregroundStyle(.text2)
                    .font(.largeTitle)
                    .onReceive(timer) { time in
                        now = time
                        // Session is over (also when it ended while the app was in the background)
                        if timerManager.remainingTime(.study, now: time) == 0 {
                            finishStudy()
                        }
                    }
                
                Button(action: {
                    if timerManager.isRunning(.study){
                        cancelStudy()
                    }else{
                        // TimerManager saves the end date and schedules the notification
                        timerManager.start(.study, duration: selectedStudyTime)
                    }
                }, label: {
                    Text( timerManager.isRunning(.study) ? "Cancel" : "Start")
                        .bold()
                        .padding()
                        .foregroundStyle(.white)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 150, height: 50)
                                .foregroundStyle( timerManager.isRunning(.study) ? .tea1 : .text1)
                        )
                })
                // Can't start studying while the rest timer is running
                .disabled(timerManager.isRunning(.rest))
                .opacity(timerManager.isRunning(.rest) ? 0.4 : 1)
                
                // Explain why the Start button is disabled
                if timerManager.isRunning(.rest){
                    Text("Rest time is running. Finish or cancel it first.")
                        .font(.footnote)
                        .foregroundStyle(.text2)
                        .padding(.top, 4)
                }
                
            }
            .onAppear(){
                viewModel.getCoins()
                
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
    
    
    // MARK: - Session results
    
    /// Called when the study time is over: saves a successful pomodoro and adds coins
    private func finishStudy() {
        // Use the duration the session was started with, not the current selection
        let duration = timerManager.duration(.study) ?? selectedStudyTime
        timerManager.stop(.study)
        
        //save success pomodoro
        viewModel.createPomodoro(time: duration, timeDate: Date.now, isDone: true)
        // 1 coin per minute studied
        viewModel.addCoins(Int(duration / 60))
        isSuccess = true
    }
    
    /// Called when the user cancels a running session: saves a failed pomodoro
    private func cancelStudy() {
        let duration = timerManager.duration(.study) ?? selectedStudyTime
        timerManager.stop(.study)
        
        //save failure pomodoro
        viewModel.createPomodoro(time: duration, timeDate: Date.now, isDone: false)
        isFailure = true
    }

}

//#Preview {
//    StudyTimeView()
//}
