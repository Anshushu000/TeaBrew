//
//  TimerView.swift
//  TeaBrew
//
//  Created by anshu Li on 22/07/25.
//

import SwiftUI

/// Timer View
struct TimerView: View {
    @State var index = 0
    // Saved with @AppStorage so the chosen times and tea survive app restarts
    // (needed for auto-start, which uses them when the next session begins)
    @AppStorage("selectedStudyTime") var selectedStudyTime: Double = 600
    @AppStorage("selectedRestTime") var selectedRestTime: Double = 300
    @AppStorage("selectedTea") var selectedTea = 0
    @State private var showingEditTimeSheet: Bool = false
    @ObservedObject var viewModel: CoredataViewModel
    /// Owns the timer state so it survives switching between Study and Rest
    @StateObject private var timerService = TimerService()
    
    /// Result pages after a study session
    @State private var isSuccess = false
    @State private var isFailure = false
    /// Checks every second whether a session has ended, no matter which page (Study/Rest) is shown
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        NavigationStack{
            VStack{
                // leaf Coins
                HStack{
                    Spacer()
                    Image(systemName: "leaf.fill")
                        .foregroundStyle(.leaf)
                    
                    Text("\(viewModel.coins?.coins ?? 0)")
                        .foregroundStyle(.text2)
                        .bold()
                        .padding(.trailing)
                }
                .padding(.horizontal)
                
                // Custom Picker button
                HStack{
                    Button(action: {
                        self.index = 0
                        
                    }, label: {
                        Text("Study Time")
                            .foregroundStyle(self.index == 0 ? .white : .gray)
                            .bold()
                            .padding(.vertical, 10)
                            .frame(maxWidth: .infinity) // share the width equally, no UIScreen
                        
                    })
                    .background(self.index == 0 ? .text1 : .clear)
                    .clipShape(Capsule())
                    
                    Button(action: {
                        self.index = 1
                        
                    }, label: {
                        Text("Rest Time")
                            .foregroundStyle(self.index == 1 ? .white : .gray)
                            .bold()
                            .padding(.vertical, 10)
                            .frame(maxWidth: .infinity) // share the width equally, no UIScreen
                        
                    })
                    .background(self.index == 1 ? .text1 : .clear)
                    .clipShape(Capsule())
                }
                .background(Color.black.opacity(0.1))
                .clipShape(Capsule())
                // Same side margins as before, without reading the screen size
                .padding(.horizontal, 25)
                .padding(.top)
                
                // Cycle progress: one dot per study session before the long rest
                cycleProgress
                    .padding(.bottom)
                
                
                VStack{
                    if index == 0{
                        StudyTimeView(viewModel: viewModel, timerService: timerService, selectedTea: $selectedTea, selectedStudyTime: $selectedStudyTime, isFailure: $isFailure)
                            .padding()
                        
                    } else{
                        RestTimerView(timerService: timerService, selectedTea: $selectedTea, selectedRestTime: $selectedRestTime)
                            .padding()
                    }
                    
                    //Edit Timer
                    HStack{
                        Text("Edit your timer")
                        Image(systemName: "pencil")
                    }
                    .foregroundStyle(.accent)
                    .onTapGesture {
                        showingEditTimeSheet.toggle()
                    }
                }
                .sheet(isPresented: $showingEditTimeSheet){
                    EditTimerView(viewModel: viewModel, timerService: timerService, selectedStudyTime: $selectedStudyTime, selectedRestTime: $selectedRestTime, selectedTea: $selectedTea)
                }
                
                Spacer()
            }
            .navigationTitle("Timer")
            .background(Color.background)
            .onAppear(){
                viewModel.getCoins()
                // Handle a session that ended while the app was closed
                checkFinishedSessions()
            }
            .onReceive(timer) { _ in
                checkFinishedSessions()
            }
            // Result pages live here (not in StudyTimeView) so they stay open
            // even when the cycle switches the page to Rest
            .fullScreenCover(isPresented: $isSuccess) {
                resultPage(isSuccess: true)
            }
            .fullScreenCover(isPresented: $isFailure) {
                resultPage(isSuccess: false)
            }
        }
        
    }
    
    // MARK: - Cycle progress
    
    /// Dots showing how many study sessions are done in this cycle
    private var cycleProgress: some View {
        HStack(spacing: 6) {
            ForEach(0..<timerService.sessionsBeforeLongRest, id: \.self) { i in
                Circle()
                    .fill(i < timerService.completedStudies ? Color.leaf : Color.black.opacity(0.1))
                    .frame(width: 10, height: 10)
            }
            if timerService.isLongRestDue {
                Text("Long rest time!")
                    .font(.footnote)
                    .foregroundStyle(.text2)
            }
        }
        // VoiceOver reads the progress as one sentence
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(timerService.completedStudies) of \(timerService.sessionsBeforeLongRest) study sessions done")
    }
    
    // MARK: - Session flow
    
    /// Finishes any session whose time is over, then moves to the next one
    private func checkFinishedSessions() {
        if timerService.remainingTime(.study) == 0 {
            finishStudy()
        }
        if timerService.remainingTime(.rest) == 0 {
            finishRest()
        }
    }
    
    /// Study time is over: save it, give coins, count it in the cycle, then go to rest
    private func finishStudy() {
        // Use the duration the session was started with, not the current selection
        let duration = timerService.duration(.study) ?? selectedStudyTime
        timerService.stop(.study)
        
        // Saves the pomodoro and adds the coin reward (rules in CoinWallet)
        viewModel.recordStudySession(duration: duration, isDone: true)
        timerService.completeStudy()
        isSuccess = true
        
        // Next: rest (long rest after N sessions)
        index = 1
        if timerService.autoStartNext {
            timerService.start(.rest,
                               duration: timerService.restDuration(shortRest: selectedRestTime),
                               teaName: TeaKind(index: selectedTea).name)
        }
    }
    
    /// Rest time is over: go back to study
    private func finishRest() {
        // endRest() also restarts the cycle after a long rest
        timerService.endRest()
        
        // Next: study
        index = 0
        if timerService.autoStartNext {
            timerService.start(.study,
                               duration: selectedStudyTime,
                               teaName: TeaKind(index: selectedTea).name)
        }
    }
    
    /// Full screen result page shown after a study session
    /// - Parameter isSuccess: `true` shows ``SuccessView``, `false` shows ``FailureView``
    private func resultPage(isSuccess: Bool) -> some View {
        VStack{
            Spacer()
            if isSuccess {
                SuccessView()
            } else {
                FailureView()
            }
            Button(action: {
                // Closing the cover goes back to the timer
                self.isSuccess = false
                self.isFailure = false
            }, label: {
                BackComponent()
            })
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        // Fill the whole screen, including behind the status bar
        .background((isSuccess ? Color.background : Color.failure).ignoresSafeArea())
    }
}


#Preview("Timer tab") {
    TimerView(viewModel: .preview())
}
