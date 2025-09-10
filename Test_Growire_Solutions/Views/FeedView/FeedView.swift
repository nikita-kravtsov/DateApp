//
//  FeedView.swift
//  Test_Growire_Solutions
//
//  Created by Никита on 10.09.25.
//

import SwiftUI

struct FeedView: View {
    
    @StateObject private var viewModel = FeedViewViewModel()
    
    @State private var activeTab: SegmentedTab = .online
    
    @ViewBuilder
    func getUserView(status: UserStatus) -> some View {
        ForEach(viewModel.users.filter{$0.status == status}) { user in
            UserView(status: user.status,
                     country: user.country,
                     name: user.name,
                     age: user.age,
                     profileImage: user.profileImage)
        }
    }
    
    var body: some View {
        VStack {
            HStack {
                Text("Feed")
                    .font(.custom("Lato-Bold", size: 20))
                    .foregroundStyle(Color.black)
                Spacer()
                HStack {
                    Text("78")
                        .foregroundStyle(Color.white)
                    Image("icon_coin")
                }
                .padding(EdgeInsets(top: 6, leading: 10, bottom: 6, trailing: 10))
                .background(Color.gray, in: Capsule())
            }
            .padding(.horizontal)
            
            NavigationStack {
                VStack(spacing: 15) {
                    SegmentedControl(tabs: SegmentedTab.allCases,
                                     height: 35,
                                     font: .body,
                                     activeTint: .primary,
                                     inActiveTint: .gray.opacity(0.5),
                                     activeTab: $activeTab) { size in
                        Rectangle()
                            .fill(.primary)
                            .frame(height: 4)
                            .padding(.horizontal, 10)
                            .frame(maxHeight: .infinity, alignment: .bottom)
                    }
                    Spacer(minLength: 0)
                    ScrollView {
                        LazyVGrid(columns: [GridItem(),
                                            GridItem()]) {
                            switch activeTab {
                            case .online:
                                getUserView(status: .online)
                            case .popular:
                                Text("popular")
                            case .new:
                                Text("new")
                            case .following:
                                Text("following")
                            }
                        }
                    }
                    
                }
            }
        }
    }
}

#Preview {
    FeedView()
}
