//
//  ScheduleView.swift
//  TeaBrew
//
//  Created by anshu Li on 16/07/25.
//

import SwiftUI

/// Created Schedule Componente and Display
struct ScheduleView: View {
    @ObservedObject public var schedule: Schedule
    /// Shared view model passed from ScheduleTimeLine
    @ObservedObject var viewModel: CoredataViewModel
    @State private var showingEditSheet: Bool = false
    @State private var isOpened: Bool = false
    
    var body: some View {
        Grid (alignment: .leading) {
            VStack{
                if !isOpened{
                    HStack{
                        Text(schedule.title ?? "No Title")
                            .font(.title3)
                            .bold()
                            .foregroundStyle(.text2)
                            .padding(.bottom, 0.5)
                        
                        Spacer()
                        
                        Text("\(schedule.duration)min")
                            .foregroundStyle(.text2)
                            .font(.title3)
                            .padding(.leading)
                    }
                    .padding()
                }else {
                        VStack{
                            HStack{
                                Text(schedule.title ?? "No Title")
                                    .font(.title3)
                                    .bold()
                                    .foregroundStyle(.text2)
                                    .padding(.bottom, 0.5)
                                Spacer()
                                
                                Image(systemName: "slider.horizontal.3")
                                    .foregroundColor(.text2)
                                    .onTapGesture {
                                        showingEditSheet.toggle()
                                        
                                    }
                            }
                            Divider()
                            
                            HStack(){
                                Text(schedule.desc ?? "No description")
                                    .foregroundStyle(.text2)
                                    .font(.callout)
                                    .padding(.trailing)
                                
                                Spacer()
                                
                                Text("\(schedule.duration)min")
                                    .foregroundStyle(.text2)
                                    .font(.title3)
                                    .padding(.leading)
                            }
                            .padding(.vertical)
                            
                            
                        }
                        .padding()
                        .sheet(isPresented: $showingEditSheet, onDismiss: {
                            viewModel.getSchedule()
                        }) {
                            EditScheduleView(schedule: schedule, viewModel: viewModel)
                        }
                    }
                }
            }
            .onTapGesture {
                    isOpened.toggle()

            }
            .background(
                ZStack{
                    Rectangle()
                        .fill(Color(schedule.color ?? "leaf").opacity(0.5))
                }
            )
        }
    }

#Preview("Schedule item") {
    let viewModel = CoredataViewModel.preview()
    // Tap an item in the canvas to open / close it
    VStack {
        ForEach(viewModel.schedules) { schedule in
            ScheduleView(schedule: schedule, viewModel: viewModel)
        }
    }
    .padding()
    .background(Color.background)
}
