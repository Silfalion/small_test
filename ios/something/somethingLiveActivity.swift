//
//  somethingLiveActivity.swift
//  something
//
//  Created on 4/3/2026.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct somethingAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct somethingLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: somethingAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension somethingAttributes {
    fileprivate static var preview: somethingAttributes {
        somethingAttributes(name: "World")
    }
}

extension somethingAttributes.ContentState {
    fileprivate static var smiley: somethingAttributes.ContentState {
        somethingAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: somethingAttributes.ContentState {
         somethingAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: somethingAttributes.preview) {
   somethingLiveActivity()
} contentStates: {
    somethingAttributes.ContentState.smiley
    somethingAttributes.ContentState.starEyes
}
