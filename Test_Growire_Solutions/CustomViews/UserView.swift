//
//  UserView.swift
//  Test_Growire_Solutions
//
//  Created by Никита on 10.09.25.
//

import SwiftUI

struct UserView: View {
    var status: UserStatus = .offline
    var country = ""
    var name = ""
    var age = ""
    var profileImage = ""
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Image(profileImage)
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .overlay(alignment: .topLeading) {
                    Image(status.image ?? "")
                        .padding(.leading)
                }
            VStack {
                HStack {
                    Image("icon_flag_spain")
                        .frame(width: 14, height: 14)
                    Text("\(name), \(age)")
                        .font(.custom("Lato-Bold", size: 16))
                        .foregroundStyle(Color.white)
                }
                
                HStack(spacing: 26) {
                    Button {
                        print("Chat tap")
                    } label: {
                        Image("icon_chat")
                            .frame(width: 22, height: 22)
                    }
                    .buttonStyle(ScaleButtonStyle())
                    
                    Button {
                        print("Live tap")
                    } label: {
                        Image("icon_live")
                            .frame(width: 32, height: 32)
                    }
                    .buttonStyle(ScaleButtonStyle())
                    
                    Button {
                        print("Like tap")
                    } label: {
                        Image("icon_like")
                            .frame(width: 22, height: 22)
                    }
                    .buttonStyle(ScaleButtonStyle())
                }
                .padding(.bottom)
            }
        }
        .frame(width: 166, height: 238)
        .ignoresSafeArea()
    }
}

#Preview {
    UserView(status: .online,
             country: "icon_flag_spain",
             name: "Anita",
             age: "22",
             profileImage: "user-1")
}



