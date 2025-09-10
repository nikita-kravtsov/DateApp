//
//  CustomPageControlView.swift
//  Test_Growire_Solutions
//
//  Created by Никита on 9.09.25.
//

import SwiftUI

struct CustomPageControlView: View {
    @Binding var currentPage: Int
    
    private(set) var images: [String] = []
    
    var body: some View {
        VStack {
            TabView(selection: $currentPage)  {
                ForEach(0..<images.count, id: \.self) { index in
                    Image(images[index])
                        .resizable()
                        .scaledToFit()
                        .tag(index)
                }
            }
            .font(.title)
            .tabViewStyle(.page(indexDisplayMode: .never))
            VStack {
                HStack {
                    Spacer()
                    HStack(spacing: 8) {
                        ForEach(0..<images.count, id: \.self) { index in
                            Circle()
                                .fill(index == currentPage ? Color.purple : Color.gray.opacity(0.5))
                                .frame(width: 8, height: 8)
                        }
                    }
                    .cornerRadius(10)
                    Spacer()
                }
            }
        }
    }
}
