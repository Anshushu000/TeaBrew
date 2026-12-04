//
//  EditScheduleView.swift
//  TeaBrew
//
//  Created by anshu Li on 18/07/25.
//

import SwiftUI

/// Edit Schedule View
///
/// Display schedule saved, and update them
struct EditScheduleView: View {
    
    @Environment(\.dismiss) var dismiss
    @ObservedObject public var schedule: Schedule
    /// Shared view model passed from ScheduleView
    @ObservedObject var viewModel: CoredataViewModel
    
    /// Schedule Atributes
    @State var title: String
    @State var desc: String
    @State private var date = Date()
    @State var duration: Int16
    @State var selectcolor : String = "tea1"
    
    /// Init the shcedule with self value in `Coredata`
    /// - Parameters:
    ///   - schedule: selected ``schedule``
    ///   - viewModel: shared view model, so saving / deleting updates the calendar right away
    init(schedule: Schedule, viewModel: CoredataViewModel) {
        _schedule = ObservedObject(wrappedValue: schedule)
        _viewModel = ObservedObject(wrappedValue: viewModel)
        
        _title = State(initialValue: schedule.title ?? "No Title")
        _desc = State(initialValue: schedule.desc ?? "No description")
        _date = State(initialValue: schedule.date ?? Date.now)
        _duration = State(initialValue: schedule.duration)
        _selectcolor = State(initialValue: schedule.color ?? "tea1")
    }
    
    /// Color  in ``MyColores``
    @State var mycolor: MyColores = MyColores()
    
    var body: some View {
        NavigationStack{
            VStack{
                Form{
                    HStack{
                        Text("Title:")
                            .foregroundStyle(.text2)

                        TextField("", text: $title)
                            .foregroundStyle(.black)

                    }
                    .listRowBackground(Color.formcolor)
                    .listRowSeparatorTint(Color.text2)
                    
                    HStack{
                        Text("Description:")
                            .foregroundStyle(.text2)

                        TextField("", text: $desc)
                            .foregroundStyle(.black)

                    }
                    .listRowBackground(Color.formcolor)
                    .listRowSeparatorTint(Color.text2)
                    
                    DatePicker("Date and time:", selection: $date)
                        .foregroundStyle(.text2)

                        .listRowBackground(Color.formcolor)
                        .listRowSeparatorTint(Color.text2)
                    
                    
                    
                    HStack{
                        Text("Duration:")
                            .foregroundStyle(.text2)

                        TextField("", value: $duration, format: .number)
                            .foregroundStyle(.black)

                        Text("min")
                            .foregroundStyle(.text2)

                    }
                    .listRowBackground(Color.formcolor)
                    .listRowSeparatorTint(Color.text2)
                    
                    VStack(alignment: .leading){
                        Text("Color:")
                            .foregroundStyle(.text2)

                        HStack{
                            ForEach(mycolor.colors){
                                i in
                                Circle()
                                    .foregroundStyle(Color(i.collor).opacity(0.5))
                                    .frame(width: 45)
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
                
                ///Delete schedule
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

#Preview("Edit schedule") {
    let viewModel = CoredataViewModel.preview()
    if let schedule = viewModel.schedules.first {
        EditScheduleView(schedule: schedule, viewModel: viewModel)
    }
}
