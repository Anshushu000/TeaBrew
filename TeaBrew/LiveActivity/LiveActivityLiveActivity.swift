//
//  LiveActivityLiveActivity.swift
//  LiveActivity
//
//  Created by anshu Li on 03/12/26.
//

import ActivityKit
import WidgetKit
import SwiftUI

// MARK: - Helpers

private extension TeaTimerAttributes {
    /// Title shown in the activity
    var title: String {
        if isStudy { return "Study Time" }
        return isLongRest ? "Long Rest" : "Rest Time"
    }
    /// SF Symbol for the session type
    var symbol: String { isStudy ? "cup.and.heat.waves.fill" : "leaf.fill" }
}

private extension TeaTimerAttributes.ContentState {
    /// Time range used by the system-driven countdown and progress bar
    var range: ClosedRange<Date> { startDate...max(startDate, endDate) }
}

// MARK: - Live Activity

/// Live Activity for the study / rest timer.
///
/// The countdown uses `Text(timerInterval:)` and `ProgressView(timerInterval:)`,
/// which the system updates by itself every second — even when the app is in the
/// background or closed. The app only starts and ends the activity.
struct TeaTimerLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: TeaTimerAttributes.self) { context in
            // Lock Screen / banner
            LockScreenView(context: context)
                .activityBackgroundTint(Color.background)
                .activitySystemActionForegroundColor(Color.text1)
            
        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded (long press on the Dynamic Island)
                DynamicIslandExpandedRegion(.leading, priority: 1) {
                    Label(context.attributes.title, systemImage: context.attributes.symbol)
                        .font(.headline)
                        .foregroundStyle(Color.leaf)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .padding(.leading, 4)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    CountdownText(context: context)
                        .font(.title2.bold())
                        .lineLimit(1)
                        .frame(maxWidth: 90, alignment: .trailing)
                        .padding(.trailing, 4)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(context.attributes.teaName)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        ProgressView(timerInterval: context.state.range, countsDown: true) {
                            EmptyView()
                        } currentValueLabel: {
                            EmptyView()
                        }
                        .tint(Color.leaf)
                    }
                    .padding(.horizontal, 4)
                }
            } compactLeading: {
                Image(systemName: context.attributes.symbol)
                    .foregroundStyle(Color.leaf)
            } compactTrailing: {
                CountdownText(context: context)
                    .font(.caption.bold())
                    .frame(width: 44)
            } minimal: {
                // shown when another app also has an activity
                Image(systemName: context.attributes.symbol)
                    .foregroundStyle(Color.leaf)
            }
            .keylineTint(Color.leaf)
        }
    }
}

// MARK: - Subviews

/// Countdown text, or "Done" once the session has ended
private struct CountdownText: View {
    let context: ActivityViewContext<TeaTimerAttributes>
    
    var body: some View {
        // isStale becomes true after the staleDate (= endDate) set by the app
        if context.isStale || context.state.endDate <= .now {
            Text("Done")
                .foregroundStyle(Color.leaf)
        } else {
            Text(timerInterval: context.state.range, countsDown: true)
                .monospacedDigit()
                .multilineTextAlignment(.trailing)
        }
    }
}

/// Lock Screen layout
private struct LockScreenView: View {
    let context: ActivityViewContext<TeaTimerAttributes>
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: context.attributes.symbol)
                    .font(.title)
                    .foregroundStyle(Color.leaf)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(context.attributes.title)
                        .font(.headline)
                        .foregroundStyle(Color.text1)
                    Text(context.attributes.teaName)
                        .font(.subheadline)
                        .foregroundStyle(Color.text2)
                }
                
                Spacer()
                
                if context.isStale || context.state.endDate <= .now {
                    Text("Time's up!")
                        .font(.title3.bold())
                        .foregroundStyle(Color.text1)
                } else {
                    CountdownText(context: context)
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundStyle(Color.text1)
                        // Keep the timer from taking all the free space
                        .frame(maxWidth: 120, alignment: .trailing)
                }
            }
            
            // Progress bar that empties as time passes
            ProgressView(timerInterval: context.state.range, countsDown: true) {
                EmptyView()
            } currentValueLabel: {
                EmptyView()
            }
            .tint(Color.leaf)
        }
        .padding()
    }
}

// MARK: - Previews

extension TeaTimerAttributes {
    fileprivate static var preview: TeaTimerAttributes {
        TeaTimerAttributes(isStudy: true, isLongRest: false, teaName: "Green Tea")
    }
}

extension TeaTimerAttributes.ContentState {
    /// 25-minute session that just started
    fileprivate static var running: TeaTimerAttributes.ContentState {
        TeaTimerAttributes.ContentState(startDate: .now, endDate: .now.addingTimeInterval(25 * 60))
    }
}

#Preview("Lock Screen", as: .content, using: TeaTimerAttributes.preview) {
    TeaTimerLiveActivity()
} contentStates: {
    TeaTimerAttributes.ContentState.running
}

#Preview("Island Expanded", as: .dynamicIsland(.expanded), using: TeaTimerAttributes.preview) {
    TeaTimerLiveActivity()
} contentStates: {
    TeaTimerAttributes.ContentState.running
}

#Preview("Island Compact", as: .dynamicIsland(.compact), using: TeaTimerAttributes.preview) {
    TeaTimerLiveActivity()
} contentStates: {
    TeaTimerAttributes.ContentState.running
}
