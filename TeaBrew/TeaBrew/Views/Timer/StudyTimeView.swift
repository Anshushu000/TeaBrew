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
    
    @State var selectedStudyTime: Double = 10
    @State var studyTime: Double = 10
    @State var selectedRestTime: Double = 10
    @State var restTime: Double = 10
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    @State var isStart = false
    @State private var showingEditTimeSheet: Bool = false
    @State private var isSuccess: Bool = false
    @State private var isFailure: Bool = false
    @State private var isNotCancel: Bool = false
    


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
            .background(Color.gray)
        }else{
            VStack{
                Image("timerTea")
                    .padding()
                
                HStack{
                    Text(timeString(from: Int(studyTime)))
                        .foregroundStyle(.text2)
                        .font(.largeTitle)
                        .onReceive(timer) { time in
                            if isStart{
                                if studyTime > 0 {
                                    studyTime -= 1
                                }else{
                                    //save success pomodoro
                                    viewModel.createPomodoro(time: selectedStudyTime, timeDate: Date.now, isDone: true)

                                    //save coins here too
                                    if (viewModel.coins == nil){
                                        viewModel.createCoins(coinsValue: Int16(selectedStudyTime/60))
                                    }else{
                                        let leafCoins = (viewModel.coins!.coins) + Int16(selectedStudyTime/60)
                                        
                                        viewModel.updateCoins(coins: viewModel.coins!, coinsValue: leafCoins)
                                    }
                                    isSuccess.toggle()
                                    isStart.toggle()
                                    studyTime = selectedStudyTime
                                }
                            }
                            else {
                                studyTime = selectedStudyTime
                            }
                        }
                        .padding(.leading)
                    
                    Image(systemName: "pencil")
                        .font(.largeTitle)
                        .foregroundStyle(.text2)
                    
                }
                .onTapGesture {
                    showingEditTimeSheet.toggle()
                }
                .padding()
                
                Button(action: {
                    if isStart{
                        isFailure.toggle()
                        isStart.toggle()
                        isNotCancel.toggle()
                        studyTime = selectedStudyTime
                        //save failure pomodoro
                        viewModel.createPomodoro(time: selectedStudyTime, timeDate: Date.now, isDone: false)
                    }else{
                        isStart.toggle()
                        isNotCancel.toggle()
                        if isNotCancel{
                            let content = UNMutableNotificationContent()
                            content.title = "Study Time Ended!"
                            content.subtitle = "It's time to break"
                            content.sound = UNNotificationSound.default
                            
                            let trigger = UNTimeIntervalNotificationTrigger(timeInterval: selectedStudyTime, repeats: false)
                            
                            let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
                            
                            UNUserNotificationCenter.current().add(request)
                        }
                    }
                }, label: {
                    Text( isStart ? "Cancel" : "Start")
                        .bold()
                        .padding()
                        .foregroundStyle(.white)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 150, height: 50)
                                .foregroundStyle( isStart ? .tea1 : .text1)
                        )
                    
                })
                
            }
            .sheet(isPresented: $showingEditTimeSheet){
                EditTimerView(selectedStudyTime: $selectedStudyTime, selectedRestTime: $selectedRestTime)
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
}

//#Preview {
//    StudyTimeView()
//}
