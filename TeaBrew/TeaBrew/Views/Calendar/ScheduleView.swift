//
//  ScheduleView.swift
//  TeaBrew
//
//  Created by anshu Li on 16/07/25.
//

import SwiftUI

//MARK: - Created Schedule Componente and Display
struct ScheduleView: View {
    @ObservedObject public var schedule: Schedule
    @ObservedObject var viewModel = CoredataViewModel()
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
                            EditScheduleView(schedule:schedule)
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
            .onAppear(){
                viewModel.getSchedule()
            }
        }
    }

