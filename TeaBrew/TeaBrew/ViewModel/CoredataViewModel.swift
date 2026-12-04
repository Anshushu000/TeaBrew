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
    
    /// Loads the saved data. On first launch, creates the default coins (0) and tea (green tea).
    ///
    /// This used to run in `ContentView.init`. Now the app creates only ONE view model
    /// (owned by `ContentView` with `@StateObject`), so this runs once.
    init() {
        getCoins()
        getTea()
        if coins == nil {
            createCoins(coinsValue: 0)
        }
        if tea == nil {
            createTea(greenTea: true, blackTea: false, whiteTea: false)
        }
    }
    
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
        // Reload so every view using the shared view model shows the change
        getSchedule()
        
    }
    
    func deleteSchedule(_ schedule: Schedule) {
        // Remove from the published list first so views update right away
        schedules.removeAll { $0 == schedule }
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
        // Remove from the published list first so views update right away
        self.pomodoro.removeAll { $0 == pomodoro }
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
        // Changing a property of a Core Data object doesn't trigger @Published,
        // so notify the views manually to refresh the coin count
        objectWillChange.send()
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
        // The overflow-safe math lives in CoinWallet
        let newValue = CoinWallet.adding(amount, to: coins?.coins ?? 0)
        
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
        // Notify views so the unlocked tea shows up right away
        objectWillChange.send()
        CoreDataModel.shared.updateBlackTea(tea: tea, blackTea: blackTea)
    }
    
    public func updateWhiteTea(tea: Tea, whiteTea: Bool){
        // Notify views so the unlocked tea shows up right away
        objectWillChange.send()
        CoreDataModel.shared.updateWhiteTea(tea: tea, whiteTea: whiteTea)
    }
    
    /// Whether a tea is already unlocked (green tea is always available)
    func isUnlocked(_ kind: TeaKind) -> Bool {
        switch kind {
        case .green: return tea?.greenTea ?? true
        case .black: return tea?.blackTea ?? false
        case .white: return tea?.whiteTea ?? false
        }
    }
    
    // MARK: - Actions that use coins
    // Views call these and only decide how to show the result (alert, haptics).
    
    /// Saves a finished study session and gives the reward when it was completed.
    /// - Parameters:
    ///   - duration: Length of the session in seconds
    ///   - isDone: `true` if completed, `false` if cancelled
    func recordStudySession(duration: Double, isDone: Bool) {
        createPomodoro(time: duration, timeDate: Date.now, isDone: isDone)
        if isDone {
            addCoins(CoinWallet.reward(forStudySeconds: duration))
        }
    }
    
    /// Pays coins and unlocks a tea.
    /// - Returns: `.success` if the tea was unlocked, `.notEnough` with the missing amount otherwise
    @discardableResult
    func buyTea(_ kind: TeaKind) -> CoinWallet.SpendResult {
        guard let coins = coins, let tea = tea else {
            // Records missing: treat as not enough coins
            return .notEnough(missing: kind.price)
        }
        
        let result = CoinWallet.spend(kind.price, from: coins.coins)
        if case .success(let newBalance) = result {
            updateCoins(coins: coins, coinsValue: newBalance)
            switch kind {
            case .green: break // always unlocked
            case .black: updateBlackTea(tea: tea, blackTea: true)
            case .white: updateWhiteTea(tea: tea, whiteTea: true)
            }
        }
        return result
    }
    
    /// Pays the delete cost and removes a record from the Time Line.
    /// - Returns: `.success` if deleted, `.notEnough` with the missing amount otherwise
    @discardableResult
    func deletePomodoroPaying(_ pomodoro: Pomodoro) -> CoinWallet.SpendResult {
        let cost = CoinWallet.deleteRecordCost
        guard let coins = coins else { return .notEnough(missing: cost) }
        
        let result = CoinWallet.spend(cost, from: coins.coins)
        if case .success(let newBalance) = result {
            updateCoins(coins: coins, coinsValue: newBalance)
            deletePomodoro(pomodoro)
        }
        return result
    }
    
}
