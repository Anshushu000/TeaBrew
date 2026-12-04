//
//  TeaTimerAttributes.swift
//  TeaBrew
//
//  Created by anshu Li on 03/12/26.
//

import ActivityKit
import Foundation

/// Data shared between the app and the Live Activity widget extension.
///
/// IMPORTANT: this file must belong to BOTH targets
/// (TeaBrew and LiveActivityExtension) in Xcode's Target Membership.
struct TeaTimerAttributes: ActivityAttributes {
    
    /// Values that could change while the activity is running
    public struct ContentState: Codable, Hashable {
        /// When the session started (start of the progress bar)
        var startDate: Date
        /// When the session ends.
        /// The countdown is drawn by the system from this date, so the app
        /// doesn't need to update the activity every second.
        var endDate: Date
    }
    
    /// Fixed values for the whole session
    
    /// `true` for study time, `false` for rest time
    var isStudy: Bool
    /// `true` for the long rest at the end of a cycle
    var isLongRest: Bool
    /// Display name of the selected tea, e.g. "Green Tea"
    var teaName: String
}
