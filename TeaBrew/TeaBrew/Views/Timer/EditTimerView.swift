//
//  EditTimer.swift
//  TeaBrew
//
//  Created by anshu Li on 18/07/25.
//

import SwiftUI

/// Edit Timer View
struct EditTimerView: View {
    
    @State var studyTime: Double = 1200
    @State var restTime: Double = 300
    @Environment(\.dismiss) var dismiss
    //Binding Atributes
    @Binding var selectedStudyTime: Double
    @Binding var selectedRestTime: Double
    
    
    
    var body: some View {
        NavigationStack{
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
                
                Slider(value: Binding(
                    get: { restTime },
                    set: { restTime = $0 }
                ),
                       in: 300...7200,
                       step: 300)
                
                //Change Thumb(Slider) Image
                .onAppear {
                        let thumbImage = UIImage(systemName: "leaf.fill")
                    UISlider.appearance().setThumbImage(thumbImage, for: .normal)
                        
                    }
                    .padding()
                    
                
                Spacer()
            }
            .foregroundStyle(.text1)
            .padding()
            .background(Color.background)
            .navigationTitle("Time")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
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
                        dismiss()
                    }
                    .foregroundColor(.accentColor)
                }
                
            }
        }
    }
}

#Preview {
    EditTimerView(selectedStudyTime: .constant(1200), selectedRestTime: .constant(300))
}
