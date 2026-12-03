//
//  LiveActivityBundle.swift
//  LiveActivity
//
//  Created by anshu Li on 03/12/26.
//

import WidgetKit
import SwiftUI

@main
struct LiveActivityBundle: WidgetBundle {
    var body: some Widget {
        // Only the timer Live Activity is used.
        // LiveActivity() (home screen widget) and LiveActivityControl() (Control Center button)
        // are Xcode template examples, removed so they don't show up for users.
        TeaTimerLiveActivity()
    }
}
