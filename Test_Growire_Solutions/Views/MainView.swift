//
//  MainView.swift
//  Test_Growire_Solutions
//
//  Created by Никита on 10.09.25.
//

import SwiftUI

enum Tab {
    case live
    case feed
    case chat
    case profile
}

struct MainView: View {
    
    @State var selectionTab: Tab = .live
    
    var body: some View {
        TabView(selection: $selectionTab) {
            LiveView()
                .tabItem {
                    Image("icon_tab_1")
                    Text("Live")
                }
                .tag(Tab.live)
            FeedView()
                .tabItem {
                    Image("icon_tab_2")
                    Text("Feed")
                }
                .tag(Tab.feed)
            ChatView()
                .tabItem {
                    Image("icon_tab_3")
                    Text("Chat")
                }
                .tag(Tab.chat)
                .badge(15)
            ProfileView()
                .tabItem {
                    Image("icon_tab_4")
                    Text("Profile")
                }
                .tag(Tab.profile)
        }
        .tint(.black)
    }
}

#Preview {
    MainView()
}
