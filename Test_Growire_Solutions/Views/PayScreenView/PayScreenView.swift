//
//  PayScreenView.swift
//  Test_Growire_Solutions
//
//  Created by Никита on 9.09.25.
//

import SwiftUI

struct PayScreenView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = PayScreenViewModel()
    
    var body: some View {
        VStack {
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 26))
                        .foregroundStyle(.gray)
                }
                .padding(.leading, 20)
                Spacer()
                Button {
                } label: {
                    Text("Restore")
                        .font(.system(size: 26))
                        .foregroundStyle(.gray)
                }
                .frame(height: 26)
                .padding(.trailing, 20)
            }
            .padding(.top, 60)
            VStack {
                ColoredTextView(text: viewModel.items[viewModel.currentPage].text,
                                color: .pink,
                                indicesToColor: viewModel.items[viewModel.currentPage].indexToColor)
                .font(.custom("Lato-Bold", size: 24))
                .lineLimit(2)
                .multilineTextAlignment(.center)
                .frame(height: 100)
                .padding(.trailing, 22)
                .padding(.leading, 22)
                
                CustomPageControlView(currentPage: $viewModel.currentPage, images: viewModel.items.map{$0.image})
            }
            .ignoresSafeArea(.all)
            
            let linearGradient = LinearGradient(gradient: Gradient(colors: [Color("color_1"), Color("color_2")]),
                                                startPoint: .bottom,
                                                endPoint: .top)
            ZStack {
                RoundedRectangleShape(curveOffset: -50)
                    .fill(linearGradient)
                    .rotationEffect(Angle.degrees(180))
                VStack(spacing: 30) {
                    VStack(spacing: 16) {
                        Text("Subscribe for $0.99 weekly")
                            .font(.custom("Lato-Bold", size: 16))
                            .foregroundStyle(Color.white)
                        Text("Plan automatically renews. Cancel anytime.")
                            .font(.system(size: 13))
                            .font(.caption)
                            .foregroundStyle(Color.white)
                    }
                    Button(action: {
                        print("Subscribe tapped")
                    }) {
                        Text("Subscribe")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                    }
                    .buttonStyle(GradientBackgroundStyle())
                    .padding(.horizontal, 20)
                    
                    HStack(spacing: 90) {
                        Button(action: {
                            
                        }) {
                            Text("Terms of Use")
                                .font(.system(size: 13, weight: .regular))
                                .foregroundColor(.white)
                                .underline()
                        }
                        Button(action: {
                            
                        }) {
                            Text("Privacy & Policy")
                                .font(.system(size: 13, weight: .regular))
                                .foregroundColor(.white)
                                .underline()
                        }
                    }
                    .font(.caption2)
                    .foregroundColor(.gray)
                }
            }
            .frame(height: 300)
        }
        .ignoresSafeArea(.all)
    }
}

#Preview {
    PayScreenView()
}



