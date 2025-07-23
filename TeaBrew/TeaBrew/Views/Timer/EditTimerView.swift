//
//  EditTimer.swift
//  TeaBrew
//
//  Created by anshu Li on 18/07/25.
//

import SwiftUI

struct EditTimerView: View {
    @State var studyTime: Double = 1200
    @State var restTime: Double = 300
    @Environment(\.dismiss) var dismiss
    @Binding var selectedStudyTime: Double
    @Binding var selectedRestTime: Double
    
    
    
    var body: some View {
        NavigationStack{
            VStack(alignment: .leading){
                HStack{
                    Text("Study Time:")
                        .font(.largeTitle)
                    Text(minuteString(from: Int(studyTime)))
                        .font(.title)
                }
                
                Slider(value: Binding(
                    get: { studyTime },
                    set: { studyTime = $0 }
                ),
                       in: 0...7200,
                       step: 300)
                    .padding()
                
                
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
                       in: 0...7200,
                       step: 300)
                .onAppear {
                        let thumbImage = UIImage(systemName: "leaf.fill")
                    UISlider.appearance().setThumbImage(thumbImage, for: .normal)
                        
                    }
                    .padding()
                    
                
                Spacer()
            }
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
