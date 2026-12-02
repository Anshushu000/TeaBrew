//
//  CoredataViewModel.swift
//  TeaBrew
//
//  Created by anshu Li on 14/07/25.
//

import Foundation


/// View Model
class CoredataViewModel: ObservableObject{
    @Published var schedules: [Schedule] = []
    @Published var pomodoro: [Pomodoro] = []
    @Published var coins: Coins?
    @Published var tea: Tea?
    
    // Schedule View Model
    func getSchedule(){
        schedules = CoreDataModel.shared.fetchAllSchedule()
    }
    
    func createSchedule(title: String, desc: String, date: Date, color: String, duration: Int16){
        let result = CoreDataModel.shared.createSchedule(title: title, desc: desc, date: date, color:color, duration: duration)
        self.schedules.append(result)
    }
    
    func updateSchedule(schedule: Schedule, title: String, desc: String, date: Date, color: String, duration: Int16){
        CoreDataModel.shared.updateSchedule(schedule: schedule, title: title, desc: desc, date: date, color:color, duration: duration)
        
    }
    
    func deleteSchedule(_ schedule: Schedule) {
        CoreDataModel.shared.deleteSchedule(schedule)
    }
    
    //Pomodoro View Model
    func getPomodoro(){
        pomodoro = CoreDataModel.shared.fetchAllPomodoro()
    }
    
    func createPomodoro(time: Double, timeDate: Date, isDone: Bool){
        let result = CoreDataModel.shared.createPomodoro(time: time, timeDate: timeDate, isDone: isDone)
        self.pomodoro.append(result)
    }
    
    func deletePomodoro(_ pomodoro: Pomodoro) {
        CoreDataModel.shared.deletePomodoro(pomodoro)
    }
    
    
    //Coins View Model
    func getCoins(){
        self.coins = CoreDataModel.shared.fetchCoin()
    }
    
    func createCoins(coinsValue: Int16){
        let result = CoreDataModel.shared.createCoins(coinsValue: coinsValue)
        self.coins = result
        print("create\(coinsValue)")
    }
    
    func updateCoins(coins:Coins, coinsValue: Int16){
        CoreDataModel.shared.updateCoins(coins: coins, coinsValue: coinsValue)
        print("update\(coinsValue)")
    }
    
    /// Safely adds leaf coins to the balance.
    ///
    /// The balance is stored as `Int16` in Core Data (max 32767). Adding with `+` would
    /// crash on overflow, so the result is computed in `Int` and clamped to the `Int16` range.
    /// If no `Coins` record exists yet, one is created.
    /// - Parameter amount: Number of coins to add (e.g. minutes studied).
    func addCoins(_ amount: Int){
        // Compute in Int to avoid Int16 overflow, then clamp to Int16 bounds
        let current = Int(coins?.coins ?? 0)
        let newValue = Int16(clamping: current + amount)
        
        if let coins = coins {
            updateCoins(coins: coins, coinsValue: newValue)
        } else {
            createCoins(coinsValue: newValue)
        }
    }
    
    
    // Tea View Model
    func getTea(){
        self.tea = CoreDataModel.shared.fetchTea()
    }
    
    func createTea(greenTea: Bool, blackTea: Bool, whiteTea: Bool){
        let result = CoreDataModel.shared.createTea(greenTea: greenTea, blackTea: blackTea, whiteTea: whiteTea)
        self.tea = result
        print("Created Tea")
    }

    public func updateBlackTea(tea: Tea, blackTea: Bool){
        CoreDataModel.shared.updateBlackTea(tea: tea, blackTea: blackTea)
    }
    
    public func updateWhiteTea(tea: Tea, whiteTea: Bool){
        CoreDataModel.shared.updateWhiteTea(tea: tea, whiteTea: whiteTea)
    }
    
}
