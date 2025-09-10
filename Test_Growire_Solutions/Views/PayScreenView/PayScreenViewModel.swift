//
//  PayScreenViewModel.swift
//  Test_Growire_Solutions
//
//  Created by Никита on 9.09.25.
//

import SwiftUI
import Combine

class PayScreenViewModel: ObservableObject {
    private(set) var items: [PayScreenModel] = []
    
    @Published var currentPage: Int = 0
    
    init() {
        setupItems()
    }
    
    private func setupItems() {
        items = [
            PayScreenModel(id: 0, text: "Get 599 Coins NOW And Every Week", image: "img-1", indexToColor: [1,2]),
            PayScreenModel(id: 1, text: "Send Unlimited Messages", image: "img-2", indexToColor: [1,2]),
            PayScreenModel(id: 2, text: "Turn Off Camera & Sound", image: "img-3", indexToColor: [0,1]),
            PayScreenModel(id: 3, text: "Mark Your Profile With VIP Status", image: "img-4", indexToColor: [4,5])
        ]
    }
    
}

