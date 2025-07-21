//
//  ScheduleView.swift
//  TeaBrew
//
//  Created by anshu Li on 15/07/25.
//

import SwiftUI

//MARK: - Time Line View
struct TimeLine: View {
    @ObservedObject var viewModel = CoredataViewModel()
    
    var time: Date
    var selectdate: Date
    
    //filter to same day and hour
    var filter:[Schedule]{
        viewModel.schedules.filter {
            time.toString(format: "h a") == $0.date!.toString(format: "h a") &&
            selectdate.toString(format: "yyyy-MM-dd") == $0.date!.toString(format: "yyyy-MM-dd")
        }
    }
    
    var body: some View {
        HStack{
            Text("\(time.toString(format: "HH")):00")
                .foregroundStyle(.text2)
                .padding()
            
            //If it is empty sfter filtering, display the line, if not, list schedule component
            if filter.isEmpty{
                Rectangle()
                    .frame(width: 270, height:2)
                    .foregroundStyle(.text2)
            }else{
                VStack{
                    ForEach(filter){
                        i in
                        Section{
                            ScheduleView(schedule: i)
                        }
                    }
                }
            }
        }
        .onAppear(){
            viewModel.getSchedule()
        }
        
    }
}



