//
//  NewEventView.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import SwiftUI

struct NewScheduleView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel = CoredataViewModel()
    
    @State var title: String = ""
    @State var desc: String = ""
    @State private var date = Date()
    @State var color: String = ""
    
    var body: some View {
        NavigationStack{
            VStack{
                Form{
                    HStack{
                        Text("Title:")
                        TextField("Title", text: $title)
                    }
                    .listRowBackground(Color.formcolor)
                    .listRowSeparatorTint(Color.text2)
                    
                    HStack{
                        Text("Description:")
                        TextField("Description", text: $desc)
                    }
                    .listRowBackground(Color.formcolor)
                    .listRowSeparatorTint(Color.text2)
                    
                    DatePicker("Date and time:", selection: $date)
                        .listRowBackground(Color.formcolor)
                        .listRowSeparatorTint(Color.text2)

                    
                    VStack{
                        Text("Color:")
                        
                    }
                    .listRowBackground(Color.formcolor)

                    
                }
                .scrollContentBackground(.hidden)
                
                
            }
            .background(Color.background)
            .navigationTitle("New Schedule")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        viewModel.createSchedule(title: title, desc: desc, date: date, color: color)
                        
                        dismiss()
                    }
                }
            }
            
            
        }
    }
}

#Preview {
    NewScheduleView()
}
