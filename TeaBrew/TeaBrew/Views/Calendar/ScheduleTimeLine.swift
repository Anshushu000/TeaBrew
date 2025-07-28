//
//  ScheduleView.swift
//  TeaBrew
//
//  Created by anshu Li on 15/07/25.
//

import SwiftUI

/// Time Line View
///
///Filter to same day and hour
/// - If it is empty after filtering, display the line, if not, list schedule component
struct ScheduleTimeLine: View {
    @ObservedObject var viewModel = CoredataViewModel()
    
    var time: Date
    var selectdate: Date
    
    /// filter to same day and hour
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



