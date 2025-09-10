//
//  UserModel.swift
//  Test_Growire_Solutions
//
//  Created by Никита on 10.09.25.
//

import Foundation
import UIKit

struct UserModel: Identifiable {
    let id: Int
    var status: UserStatus
    var country: String
    var name: String
    var age: String
    var profileImage: String
    
 
}
enum UserStatus {
    case online
    case recently
    case offline
}

extension UserStatus {
    var image: String? {
        switch self {
        case .online:
            return "icon_online"
        case .recently:
            return "icon_recently"
        case .offline:
            return "icon_offline"
        }
    }
}
