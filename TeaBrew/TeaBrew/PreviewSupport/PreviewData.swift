//
//  PreviewData.swift
//  TeaBrew
//
//  Created by anshu Li on 04/12/26.
//

// Sample data for Xcode Previews only.
// Not wrapped in `#if DEBUG`: #Preview blocks are still compiled in Release builds
// (e.g. when archiving for the App Store), so they need these helpers to exist there too.
import Foundation

extension CoredataViewModel {
    
    /// A view model filled with sample data for previews.
    ///
    /// In previews Core Data runs in memory (see `CoreDataModel.init`),
    /// so nothing here is saved to the real app data.
    /// - Parameters:
    ///   - coins: Leaf coin balance
    ///   - unlockAllTeas: Unlock black and white tea
    ///   - withHistory: Add some Time Line records
    ///   - withSchedules: Add some calendar items for today
    static func preview(coins: Int16 = 120,
                        unlockAllTeas: Bool = false,
                        withHistory: Bool = true,
                        withSchedules: Bool = true) -> CoredataViewModel {
        let viewModel = CoredataViewModel()
        let store = CoreDataModel.shared
        
        // Previews in the same file share the in-memory store: clear old samples first
        store.fetchAllPomodoro().forEach { store.deletePomodoro($0) }
        store.fetchAllSchedule().forEach { store.deleteSchedule($0) }
        
        // Coins
        if let wallet = viewModel.coins {
            viewModel.updateCoins(coins: wallet, coinsValue: coins)
        }
        
        // Teas (reset first, then unlock if asked)
        if let tea = viewModel.tea {
            viewModel.updateBlackTea(tea: tea, blackTea: unlockAllTeas)
            viewModel.updateWhiteTea(tea: tea, whiteTea: unlockAllTeas)
        }
        
        // Time Line: two completed sessions and one failed
        if withHistory {
            viewModel.createPomodoro(time: 1500, timeDate: .now.addingTimeInterval(-3 * 3600), isDone: true)
            viewModel.createPomodoro(time: 600, timeDate: .now.addingTimeInterval(-2 * 3600), isDone: false)
            viewModel.createPomodoro(time: 3000, timeDate: .now.addingTimeInterval(-3600), isDone: true)
        }
        
        // Calendar: two items today at 9:00 and 14:00
        if withSchedules {
            let today = Calendar.current.startOfDay(for: .now)
            viewModel.createSchedule(title: "Math homework",
                                     desc: "Chapter 3 exercises",
                                     date: today.addingTimeInterval(9 * 3600),
                                     color: "tea2",
                                     duration: 50)
            viewModel.createSchedule(title: "Read",
                                     desc: "Two chapters",
                                     date: today.addingTimeInterval(14 * 3600),
                                     color: "tea4",
                                     duration: 30)
        }
        
        viewModel.getPomodoro()
        viewModel.getSchedule()
        return viewModel
    }
}

extension TimerService {
    
    /// A timer service with its own empty storage, for previews.
    ///
    /// Uses a fresh `UserDefaults` suite, so previews don't affect each other
    /// or the real app settings.
    /// - Parameters:
    ///   - running: Start this timer (nil = nothing running)
    ///   - completedStudies: Study sessions already done in the cycle
    static func preview(running: Mode? = nil, completedStudies: Int = 0) -> TimerService {
        let defaults = UserDefaults(suiteName: "preview-\(UUID().uuidString)") ?? .standard
        let service = TimerService(defaults: defaults)
        
        for _ in 0..<completedStudies {
            service.completeStudy()
        }
        if let running = running {
            service.start(running, duration: running == .study ? 1500 : 300, teaName: TeaKind.green.name)
        }
        return service
    }
}
