//
//  ContentView.swift
//  Purple Conecpt
//
//  Created by Antonio Adrian Chavez on 11/6/24.
//

import SwiftUI
struct ContentView: View {

    @State private var selectedTab = 2

    // MARK: - Accent Color

    @AppStorage("accentColor")
    private var accentColor = "Purple"

    var body: some View {

        TabView(selection: $selectedTab) {

            // MARK: - Contacts

            ContactsView()
                .tabItem {

                    Image(
                        systemName: "person.text.rectangle.fill"
                    )

                    Text("Contacts")

                }
                .tag(0)

            // MARK: - Recent

            RecentView()
                .tabItem {

                    Image(systemName: "clock.fill")

                    Text("Recent")

                }
                .tag(1)

            // MARK: - Dial (Default)

            DialView()
                .tabItem {

                    Image(
                        systemName: "circle.grid.3x3.fill"
                    )

                    Text("Dial")

                }
                .tag(2)

            // MARK: - Sign Mail

            SignMailView(
                contacts: [
                    SignMailContactModel(
                        contactName: "Alice Johnson",
                        contactLabel: "Interpreter",
                        videoThumbnail: "video_thumbnail"
                    ),
                    SignMailContactModel(
                        contactName: "Bob Smith",
                        contactLabel: "Supporter",
                        videoThumbnail: "video_thumbnail"
                    )
                ]
            )
            .tabItem {

                Image(
                    systemName: "person.crop.square.badge.video"
                )

                Text("Sign Mail")

            }
            .tag(3)

            // MARK: - Settings

            SettingsView()
                .tabItem {

                    Image(systemName: "gear")

                    Text("Settings")

                }
                .tag(4)

        }

        // MARK: - Dynamic System Accent Color

        .tint(
            AppAccentColor.color(for: accentColor)
        )

    }

}
#Preview {
    ContentView()
}
