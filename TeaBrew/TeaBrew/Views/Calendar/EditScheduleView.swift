//
//  EditScheduleView.swift
//  TeaBrew
//
//  Created by anshu Li on 18/07/25.
//

import SwiftUI

struct EditScheduleView: View {
    
    @Environment(\.dismiss) var dismiss
    @ObservedObject public var schedule: Schedule
    @ObservedObject var viewModel = CoredataViewModel()
    
    
    @State var title: String
    @State var desc: String
    @State private var date = Date()
    @State var duration: Int16
    @State var selectcolor : String = "tea1"
    
    init(schedule: Schedule) {
        self.schedule = schedule
        
        self.title = schedule.title ?? "No Title"
        self.desc = schedule.desc ?? "No description"
        self.date = schedule.date ?? Date.now
        self.duration = schedule.duration
        self.selectcolor = schedule.color ?? "tea1"
    }
    
    @State var mycolor: MyColores = MyColores()
    
    var body: some View {
        NavigationStack{
            VStack{
                Form{
                    HStack{
                        Text("Title:")
                        TextField("", text: $title)
                    }
                    .listRowBackground(Color.formcolor)
                    .listRowSeparatorTint(Color.text2)
                    
                    HStack{
                        Text("Description:")
                        TextField("", text: $desc)
                    }
                    .listRowBackground(Color.formcolor)
                    .listRowSeparatorTint(Color.text2)
                    
                    DatePicker("Date and time:", selection: $date)
                        .listRowBackground(Color.formcolor)
                        .listRowSeparatorTint(Color.text2)
                    
                    HStack{
                        Text("Duration:")
                        TextField("", value: $duration, format: .number)
                        Text("min")
                    }
                    .listRowBackground(Color.formcolor)
                    .listRowSeparatorTint(Color.text2)
                    
                    VStack(alignment: .leading){
                        Text("Color:")
                        HStack{
                            ForEach(mycolor.colors){
                                i in
                                Circle()
                                    .foregroundStyle(Color(i.collor).opacity(0.5))
                                    .frame(width: 45)
                                ///Display selected color
                                    .overlay(
                                        Circle()
                                            .stroke(
                                                i.isSelected ? Color.text1 : Color.clear,
                                                lineWidth: 5)
                                    )
                                    .padding(2)
                                    .onTapGesture{
                                        selectcolor = i.collor
                                        mycolor.chooseColor(color: selectcolor)
                                    }
                            }
                        }
                    }
                    .listRowBackground(Color.formcolor)
                    .listRowSeparatorTint(Color.text2)
                    
                }
                .scrollContentBackground(.hidden)
                
                Text("Delete")
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .frame(width: 200, height: 50)
                            .foregroundStyle(.tea1)
                    )
                    .onTapGesture {
                        viewModel.deleteSchedule(schedule)
                        dismiss()
                    }
                Spacer()
            }
            .background(Color.background)
            .navigationTitle("Edit")
            .navigationBarTitleDisplayMode(.inline)
            
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    /*Save Button*/
                    Button("Save") {
                        viewModel.updateSchedule(schedule: schedule, title: title, desc: desc, date: date, color: selectcolor, duration: duration)
                        dismiss()
                    }
                }
                /*Cancel Button*/
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
        
    }
    
}



