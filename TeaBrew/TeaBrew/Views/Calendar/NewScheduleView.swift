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
    @State var duration: Int16 = 0
    @State var selectcolor : String = "tea1"

    @State var mycolor: MyColores = MyColores()
    
    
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
                                    .overlay(
                                        Circle()
                                            .stroke(
                                                i.isSelected ? Color.text1 : Color.clear,
                                               lineWidth: 5)
                                    )
                                    .padding(2)
                                    .onTapGesture{
                                        print("clicked\(i.collor)")
                                        selectcolor = i.collor
                                        mycolor.chooseColor(color: selectcolor)
                                        print(selectcolor)
                                        print("\(i.isSelected)")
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
                Button("Add") {
                    viewModel.createSchedule(title: title, desc: desc, date: date, color: selectcolor, duration: duration)
                    
                    dismiss()
                }
            }
        }
        
        
    }
}


#Preview {
    NewScheduleView()
}
