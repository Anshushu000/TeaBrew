//
//  TimerService.swift
//  TeaBrew
//
//  Created by anshu Li on 02/12/26.
//

import ActivityKit
import Foundation
import UserNotifications

/// Shared state for the study and rest timers.
///
/// The timer state used to live in `@State` inside `StudyTimeView` / `RestTimerView`,
/// so it was lost whenever those views were recreated (e.g. switching between Study and Rest).
/// Keeping it here means:
/// - Switching Study / Rest or switching tabs no longer resets a running timer.
/// - The end date is saved in `UserDefaults`, so a running timer is restored
///   even if the system closes the app while it is in the background.
final class TimerService: ObservableObject {
    
    /// The two kinds of timer in the app
    enum Mode: String, CaseIterable {
        case study
        case rest
    }
    
    /// End date of each running timer (no value = not running)
    @Published private var endDates: [Mode: Date] = [:]
    /// Duration (in seconds) each running timer was started with
    private var durations: [Mode: Double] = [:]
    
    /// Where timer state and settings are saved.
    /// The app uses `.standard`; previews pass their own empty storage.
    private let defaults: UserDefaults
    
    // MARK: - Pomodoro cycle
    // Study and rest alternate; after N completed study sessions the rest is a long rest.
    // These values are saved in UserDefaults so they survive app restarts.
    
    /// Automatically start the next session (study -> rest -> study ...) when one ends
    @Published var autoStartNext: Bool = false {
        didSet { defaults.set(autoStartNext, forKey: Keys.autoStartNext) }
    }
    /// Number of completed study sessions before a long rest (default 4)
    @Published var sessionsBeforeLongRest: Int = 4 {
        didSet { defaults.set(sessionsBeforeLongRest, forKey: Keys.sessionsBeforeLongRest) }
    }
    /// Length of the long rest in seconds (default 15 min)
    @Published var longRestDuration: Double = 900 {
        didSet { defaults.set(longRestDuration, forKey: Keys.longRestDuration) }
    }
    /// Study sessions completed in the current cycle (reset after a long rest)
    @Published private(set) var completedStudies: Int = 0 {
        didSet { defaults.set(completedStudies, forKey: Keys.completedStudies) }
    }
    
    /// UserDefaults keys for the cycle settings
    private enum Keys {
        static let autoStartNext = "cycle.autoStartNext"
        static let sessionsBeforeLongRest = "cycle.sessionsBeforeLongRest"
        static let longRestDuration = "cycle.longRestDuration"
        static let completedStudies = "cycle.completedStudies"
    }
    
    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        
        // Restore the cycle settings (keep the defaults when nothing was saved yet)
        if defaults.object(forKey: Keys.autoStartNext) != nil {
            autoStartNext = defaults.bool(forKey: Keys.autoStartNext)
        }
        if defaults.object(forKey: Keys.sessionsBeforeLongRest) != nil {
            sessionsBeforeLongRest = defaults.integer(forKey: Keys.sessionsBeforeLongRest)
        }
        if defaults.object(forKey: Keys.longRestDuration) != nil {
            longRestDuration = defaults.double(forKey: Keys.longRestDuration)
        }
        completedStudies = defaults.integer(forKey: Keys.completedStudies)
        
        // Restore timers that were still running when the app was closed
        for mode in Mode.allCases {
            let savedEnd = defaults.double(forKey: endDateKey(mode))
            if savedEnd > 0 {
                endDates[mode] = Date(timeIntervalSince1970: savedEnd)
                durations[mode] = defaults.double(forKey: durationKey(mode))
            }
        }
        
        // If no timer is running, remove any Live Activity left over from a previous launch
        if endDates.isEmpty {
            endLiveActivities()
        }
    }
    
    
    // MARK: - Cycle
    
    /// `true` when the next (or current) rest should be a long rest
    var isLongRestDue: Bool {
        completedStudies >= sessionsBeforeLongRest
    }
    
    /// Rest length to use: the long rest when it's due, otherwise the normal rest
    /// - Parameter shortRest: The normal rest length selected by the user
    func restDuration(shortRest: Double) -> Double {
        isLongRestDue ? longRestDuration : shortRest
    }
    
    /// Counts a completed study session for the cycle
    func completeStudy() {
        // Cap the count so it doesn't grow forever if the long rest is skipped
        completedStudies = min(completedStudies + 1, sessionsBeforeLongRest)
    }
    
    /// Stops the rest timer (finished or cancelled).
    /// After a long rest the cycle starts over.
    func endRest() {
        let wasLongRest = isLongRestDue
        stop(.rest)
        if wasLongRest {
            completedStudies = 0
        }
    }
    
    // MARK: - Reading state
    
    /// Whether the timer of this mode is running
    func isRunning(_ mode: Mode) -> Bool {
        endDates[mode] != nil
    }
    
    /// Whether this timer can be started.
    /// Only one timer may run at a time, so it can't start while the other one is running.
    func canStart(_ mode: Mode) -> Bool {
        !isRunning(mode) && Mode.allCases.allSatisfy { $0 == mode || !isRunning($0) }
    }
    
    /// Seconds left for this mode, rounded up (e.g. shows 10:00 right after starting).
    /// - Returns: `nil` when the timer is not running, `0` when the time is over
    func remainingTime(_ mode: Mode, now: Date = .now) -> Double? {
        guard let endDate = endDates[mode] else { return nil }
        return max(0, endDate.timeIntervalSince(now).rounded(.up))
    }
    
    /// The duration the running timer was started with.
    /// Used when saving the session, so editing the timer mid-session doesn't change the record.
    func duration(_ mode: Mode) -> Double? {
        durations[mode]
    }
    
    // MARK: - Actions
    
    /// Starts a timer and schedules its "time ended" notification
    /// - Parameters:
    ///   - mode: Study or rest
    ///   - duration: Length of the session in seconds
    ///   - teaName: Selected tea, shown in the Live Activity
    func start(_ mode: Mode, duration: Double, teaName: String) {
        // Safety check: never run study and rest at the same time
        guard canStart(mode) else { return }
        
        let endDate = Date.now.addingTimeInterval(duration)
        endDates[mode] = endDate
        durations[mode] = duration
        
        // Persist so the timer can be restored after the app is closed
        defaults.set(endDate.timeIntervalSince1970, forKey: endDateKey(mode))
        defaults.set(duration, forKey: durationKey(mode))
        
        scheduleNotification(for: mode, after: duration)
        startLiveActivity(for: mode, endDate: endDate, teaName: teaName)
    }
    
    /// Stops a timer (cancelled or finished) and removes its notification
    func stop(_ mode: Mode) {
        endDates[mode] = nil
        durations[mode] = nil
        
        defaults.removeObject(forKey: endDateKey(mode))
        defaults.removeObject(forKey: durationKey(mode))
        
        // Only remove this timer's notification, so the other timer's notification is kept
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: [notificationID(mode)])
        center.removeDeliveredNotifications(withIdentifiers: [notificationID(mode)])
        
        // Only one timer runs at a time, so ending all activities is safe
        endLiveActivities()
    }
    
    // MARK: - Live Activity
    
    /// Shows the countdown on the Lock Screen and in the Dynamic Island
    private func startLiveActivity(for mode: Mode, endDate: Date, teaName: String) {
        // The user can turn Live Activities off in Settings
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }
        
        // Make sure there is never more than one TeaBrew activity
        endLiveActivities()
        
        let attributes = TeaTimerAttributes(
            isStudy: mode == .study,
            // Lets the Live Activity show "Long Rest" instead of "Rest Time"
            isLongRest: mode == .rest && isLongRestDue,
            teaName: teaName
        )
        let state = TeaTimerAttributes.ContentState(startDate: .now, endDate: endDate)
        // staleDate = endDate: after it, the widget can show "Time's up!" even if the app is not running
        let content = ActivityContent(state: state, staleDate: endDate)
        
        do {
            _ = try Activity.request(attributes: attributes, content: content, pushType: nil)
        } catch {
            print("Could not start Live Activity: \(error.localizedDescription)")
        }
    }
    
    /// Removes every TeaBrew Live Activity right away
    private func endLiveActivities() {
        // Read from `Activity.activities` instead of keeping a reference,
        // so this also works after the app was closed and reopened
        let activities = Activity<TeaTimerAttributes>.activities
        guard !activities.isEmpty else { return }
        Task {
            for activity in activities {
                await activity.end(nil, dismissalPolicy: .immediate)
            }
        }
    }
    
    // MARK: - Notification
    
    /// Schedules the local notification shown when the timer ends
    private func scheduleNotification(for mode: Mode, after seconds: Double) {
        let content = UNMutableNotificationContent()
        switch mode {
        case .study:
            content.title = "Study Time Ended!"
            // This session will complete the cycle when the count reaches the limit
            let longRestNext = completedStudies + 1 >= sessionsBeforeLongRest
            content.subtitle = longRestNext ? "Time for a long break" : "It's time to break"
        case .rest:
            content.title = isLongRestDue ? "Long Break Ended!" : "Break Time Ended!"
            content.subtitle = "It's time to study"
        }
        content.sound = UNNotificationSound.default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: seconds, repeats: false)
        // A fixed identifier per mode lets us cancel exactly this notification later
        let request = UNNotificationRequest(identifier: notificationID(mode), content: content, trigger: trigger)
        
        // Ask for permission here (once, when a timer first starts) instead of on every onAppear.
        // If the user already answered, this returns right away without showing a prompt.
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if let error = error {
                print(error.localizedDescription)
            }
            guard granted else { return }
            center.add(request)
        }
    }
    
    // MARK: - Keys
    
    private func endDateKey(_ mode: Mode) -> String { "timer.\(mode.rawValue).endDate" }
    private func durationKey(_ mode: Mode) -> String { "timer.\(mode.rawValue).duration" }
    private func notificationID(_ mode: Mode) -> String { "timer.\(mode.rawValue).notification" }
}
