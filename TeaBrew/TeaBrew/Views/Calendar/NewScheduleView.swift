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
    
    var body: some View {
        NavigationStack{
            VStack{
                Form{
                    HStack{
                        Text("Title:")
                        TextField("Title", text: $title)
                    }
                    
                    HStack{
                        Text("Description:")
                        TextField("Description", text: $title)
                    }
                    
                    DatePicker("Date and time:", selection: $date)
                    
                }
                .navigationTitle("New Schedule")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Add") {
                            viewModel.createSchedule(title: title, descriptions: desc, date: date)
                            
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    NewScheduleView()
}
