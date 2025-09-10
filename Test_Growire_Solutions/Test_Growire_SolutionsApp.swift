//
//  Test_Growire_SolutionsApp.swift
//  Test_Growire_Solutions
//
//  Created by Никита on 9.09.25.
//

import SwiftUI

@main
struct Test_Growire_SolutionsApp: App {
    
    @State private var isPresentPayScreen: Bool = false
    
    var body: some Scene {
        WindowGroup {
            MainView()
                .sheet(isPresented: $isPresentPayScreen) {
                    PayScreenView()
                }
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            isPresentPayScreen = true
                        }
                    }
                }
        }
    }
}
