//
//  NewEventView.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import SwiftUI


/// Created New Schedule
///
/// - get input of data and saved them
struct NewScheduleView: View {
    @Environment(\.dismiss) var dismiss
    /// Shared view model passed from CalendarView, so the new schedule shows up right away
    @ObservedObject var viewModel: CoredataViewModel
    
    // Atributes of schedule
    @State var title: String = ""
    @State var desc: String = ""
    @State private var date = Date()
    @State var duration: Int16 = 0
    /// start with color `tea1`
    @State var selectcolor : String = "tea1"

    @State var mycolor: MyColores = MyColores()
    
    
    var body: some View {
        NavigationStack{
            VStack{
                //Get input
                Form{
                    HStack{
                        Text("Title:")
                            .foregroundStyle(.text2)

                        TextField("Title", text: $title)
                            .foregroundStyle(.black)

                    }
                    .listRowBackground(Color.formcolor)
                    .listRowSeparatorTint(Color.text2)
                    
                    HStack{
                        Text("Description:")
                            .foregroundStyle(.text2)

                        TextField("Description", text: $desc)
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
                .listRowBackground(Color.formcolor)
            }
            .scrollContentBackground(.hidden)
        }
        .background(Color.background)
        .navigationTitle("New Schedule")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                //Save atributes of schedule
                Button("Add") {
                    viewModel.createSchedule(title: title, desc: desc, date: date, color: selectcolor, duration: duration)
                    
                    dismiss()
                }
            }
        }
    }
}


#Preview("New schedule") {
    // NavigationStack so the toolbar (Add button) shows like in the app
    NavigationStack {
        NewScheduleView(viewModel: .preview(withSchedules: false))
    }
}
