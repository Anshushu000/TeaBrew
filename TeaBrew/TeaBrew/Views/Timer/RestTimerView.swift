//
//  RestTimerView.swift
//  TeaBrew
//
//  Created by anshu Li on 22/07/25.
//

import SwiftUI
/// Rest Timer View
struct RestTimerView: View {
    @Binding var selectedStudyTime: Double
    @State var studyTime: Double = 60
    @Binding var selectedRestTime: Double
    @State var restTime: Double = 10
    /// timer with 1 seconds
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    @State var isStart = false
    @State private var showingEditTimeSheet: Bool = false
    
    var body: some View {
        VStack{
            Image("timerTea")
                .padding()
            
                Text(timeString(from: Int(restTime)))
                    .foregroundStyle(.text2)
                    .font(.largeTitle)
                //Countdown Timer
                    .onReceive(timer) { time in
                        if isStart{
                            if restTime > 0 {
                                restTime -= 1
                            }else{
                                isStart.toggle()
                                restTime = selectedRestTime
                            }
                        }
                        else {
                            ///changed restTime to selectedRestTime(Binding), in the time stop phase
                            restTime = selectedRestTime
                        }
                    }

            
            Button(action: {
                if isStart{
                    isStart.toggle()
                    restTime = selectedRestTime
                }else{
                    isStart.toggle()
                    // Notification Content
                    let content = UNMutableNotificationContent()
                    content.title = "Break Time Ended!"
                    content.subtitle = "It's time to study"
                    content.sound = UNNotificationSound.default
                    
                    // Notification interval trigger
                    let trigger = UNTimeIntervalNotificationTrigger(timeInterval: selectedRestTime, repeats: false)
                    
                    //Notification Request
                    let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
                    
                    UNUserNotificationCenter.current().add(request)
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
