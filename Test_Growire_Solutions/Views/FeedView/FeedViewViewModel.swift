//
//  FeedViewViewModel.swift
//  Test_Growire_Solutions
//
//  Created by Никита on 10.09.25.
//

import Foundation
import Combine

class FeedViewViewModel: ObservableObject {
    private(set) var users: [UserModel] = []
    
    init() {
        setupUsers()
    }
    
    private func setupUsers() {
        users = [
            UserModel(id: 0, status: .online, country: "icon_flag_spain", name: "Anita", age: "22", profileImage: "user-1"),
            UserModel(id: 1, status: .online, country: "icon_flag_spain", name: "Samanta", age: "25", profileImage: "user-2"),
            UserModel(id: 2, status: .online, country: "icon_flag_spain", name: "Carmen", age: "21", profileImage: "user-3"),
            UserModel(id: 3, status: .online, country: "icon_flag_spain", name: "Soldead", age: "27", profileImage: "user-4"),
            UserModel(id: 4, status: .online, country: "icon_flag_spain", name: "Liza", age: "26", profileImage: "user-5"),
            UserModel(id: 5, status: .online, country: "icon_flag_spain", name: "Veronika", age: "19", profileImage: "user-6"),
        ]
    }
    
}
