//
//  EditTimer.swift
//  TeaBrew
//
//  Created by anshu Li on 18/07/25.
//

import SwiftUI


/// Edit Timer View
struct EditTimerView: View {
    
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: CoredataViewModel
    /// Cycle settings are saved in TimerService
    @ObservedObject var timerService: TimerService
    
    @State var studyTime: Double = 1200
    @State var restTime: Double = 300
    @State var teas = 0
    
    // Draft values for the cycle settings; saved only when tapping Done
    @State private var autoStartNext = false
    @State private var sessionsBeforeLongRest = 4
    @State private var longRestTime: Double = 900
    
    //Binding Atributes
    @Binding var selectedStudyTime: Double
    @Binding var selectedRestTime: Double
    @Binding var selectedTea: Int

    var body: some View {
        NavigationStack {
            // Scrollable, since the cycle settings make the page taller
            ScrollView {
            VStack(alignment: .leading){
                //Study Time
                HStack{
                    Text("Study Time:")
                        .font(.largeTitle)
                    Text(minuteString(from: Int(studyTime)))
                        .font(.title)
                }
                ///slider with 5 min step
                Slider(value: Binding(
                    get: { studyTime },
                    set: { studyTime = $0 }
                ),
                       in: 300...7200,
                       step: 300)
                .padding()
                
                //Rest Time
                HStack{
                    Text("Rest Time:")
                        .font(.largeTitle)
                    Text(minuteString(from: Int(restTime)))
                        .font(.title)
                }
                .padding(.top)
                
                Slider(value: Binding(
                    get: { restTime },
                    set: { restTime = $0 }
                ),
                       in: 300...7200,
                       step: 300)
                .padding(.horizontal)
                .padding(.top)
                
                //Picker to select tea
                HStack{
                    Text("Select Tea:")
                        .font(.largeTitle)
                    
                    Picker("", selection: $teas) {
                        if viewModel.tea?.greenTea ?? true {
                            Text("Green Tea").tag(0)
                                .bold()
                                .foregroundStyle(.accent)
                        }
                        
                        if viewModel.tea?.blackTea ?? false {
                            Text("Black Tea").tag(1)
                                .bold()
                                .foregroundStyle(.accent)
                        }
                        
                        if viewModel.tea?.whiteTea ?? false {
                            Text("White Tea").tag(2)
                                .bold()
                                .foregroundStyle(.accent)
                        }
                    }
                    .pickerStyle(WheelPickerStyle())
                }
                
                // MARK: Cycle settings
                Text("Cycle")
                    .font(.largeTitle)
                    .padding(.top)
                
                // Start the next session by itself when one ends
                Toggle("Auto-start next session", isOn: $autoStartNext)
                    .font(.title3)
                    .tint(.leaf)
                
                // How many study sessions before the long rest (2 to 8)
                Stepper("Long rest every \(sessionsBeforeLongRest) sessions", value: $sessionsBeforeLongRest, in: 2...8)
                    .font(.title3)
                    .padding(.top, 8)
                
                HStack{
                    Text("Long Rest:")
                        .font(.title3)
                    Text(minuteString(from: Int(longRestTime)))
                        .font(.title3)
                }
                .padding(.top, 8)
                
                ///slider with 5 min step, 5 to 60 min
                Slider(value: $longRestTime, in: 300...3600, step: 300)
                    .padding(.horizontal)
                
                Spacer()
            }
            .foregroundStyle(.text1)
            .padding()
            }
            .background(Color.background)
            .navigationTitle("Time")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.red)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    //Save Binding
                    Button("Done") {
                        selectedStudyTime = studyTime
                        selectedRestTime = restTime
                        selectedTea = teas
                        // Save the cycle settings
                        timerService.autoStartNext = autoStartNext
                        timerService.sessionsBeforeLongRest = sessionsBeforeLongRest
                        timerService.longRestDuration = longRestTime
                        dismiss()
                    }
                    .foregroundColor(.text3)
                }
                
            }
            //Change Thumb(Slider) Image
            .onAppear {
                let thumbImage = UIImage(systemName: "leaf.fill")
                UISlider.appearance().setThumbImage(thumbImage, for: .normal)
                
                viewModel.getTea()
                
                // Start from the current settings instead of the fixed defaults (20 min / 5 min / green tea)
                studyTime = selectedStudyTime
                restTime = selectedRestTime
                teas = selectedTea
                autoStartNext = timerService.autoStartNext
                sessionsBeforeLongRest = timerService.sessionsBeforeLongRest
                longRestTime = timerService.longRestDuration
            }
        }
    }
}

#Preview("Edit timer") {
    EditTimerView(viewModel: .preview(unlockAllTeas: true), timerService: .preview(),
                  selectedStudyTime: .constant(1500), selectedRestTime: .constant(300), selectedTea: .constant(0))
}
