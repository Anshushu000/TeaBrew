//
//  TimerView.swift
//  TeaBrew
//
//  Created by anshu Li on 18/07/25.
//

import SwiftUI

struct TimerView: View {
    
    @State var selectedStudyTime: Double = 1200
    @State var studyTime: Double = 1200
    @State var restTime: Double = 300
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    @State var isStart = false
    @State private var showingEditTimeSheet: Bool = false
    
    
    var body: some View {
        NavigationStack{
            VStack{
                Image("timerTea")
                
                HStack{
                    Text(timeString(from: Int(studyTime)))
                        .font(.largeTitle)
                        .onReceive(timer) { time in
                            if isStart{
                                if studyTime > 0 {
                                    studyTime -= 1
                                }
                            }
                            else {
                                studyTime = selectedStudyTime
                            }
                        }
                        .padding(.leading)
                    Image(systemName: "pencil")
                        .font(.largeTitle)
                }
                .onTapGesture {
                    showingEditTimeSheet.toggle()
                }
                .padding()
                
                Button(action: {
                    if isStart{
                        isStart.toggle()
                        studyTime = selectedStudyTime
                    }else{
                        isStart.toggle()
                    }
                    
                }, label: {
                    if isStart{
                        Text("Cancel")
                            .foregroundStyle(.white)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .frame(width: 150, height: 50)
                                    .foregroundStyle(.tea1)
                            )
                    }else{
                        Text("Start")
                            .foregroundStyle(.white)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .frame(width: 150, height: 50)
                                    .foregroundStyle(.text1)
                            )
                    }
                    
                })
                
            }
            .navigationTitle("Timer")
            .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
            .background(Color.background)
            .sheet(isPresented: $showingEditTimeSheet){
                EditTimerView(selectedStudyTime: $selectedStudyTime, selectedRestTime: $restTime)
            }
            
        }
    }
}

#Preview {
    TimerView()
}
