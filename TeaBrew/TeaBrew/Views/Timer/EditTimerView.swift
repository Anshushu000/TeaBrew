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
    
    @State var studyTime: Double = 1200
    @State var restTime: Double = 300
    @State var teas = 0
    
    //Binding Atributes
    @Binding var selectedStudyTime: Double
    @Binding var selectedRestTime: Double
    @Binding var selectedTea: Int

    var body: some View {
        NavigationStack {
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
                Spacer()
            }
            .foregroundStyle(.text1)
            .padding()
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
            }
        }
    }
}

//
//#Preview {
//    EditTimerView(selectedStudyTime: .constant(1200), selectedRestTime: .constant(300))
//}
