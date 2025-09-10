//
//  SegmentedControl.swift
//  Test_Growire_Solutions
//
//  Created by Никита on 10.09.25.
//

import SwiftUI

enum SegmentedTab: String, CaseIterable {
    case online = "Online"
    case popular = "Popular"
    case new = "New"
    case following = "Following"
}

struct SegmentedControl<Indicator: View>: View {
    var tabs: [SegmentedTab] = []
    var height: CGFloat = 45
    var font: Font = .title3
    var activeTint: Color
    var inActiveTint: Color
    
    @Binding var activeTab: SegmentedTab
    
    @State private var excessTabWidth: CGFloat = .zero
    @State private var minX: CGFloat = .zero
    
    @ViewBuilder var indicatorView: (CGSize) -> Indicator
    
    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let containerWidhtForEachTab = size.width / CGFloat(tabs.count)
            
            HStack(spacing: 0) {
                ForEach(tabs, id: \.rawValue) { tab in
                    Group {
                        Text(tab.rawValue)
                    }
                    .font(font)
                    .foregroundStyle(activeTab == tab ? activeTint : inActiveTint)
                    .animation(.snappy, value: activeTab)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .contentShape(.rect)
                    .onTapGesture {
                        if let index = tabs.firstIndex(of: tab), let activeIndex = tabs.firstIndex(of: activeTab) {
                            activeTab = tab
                            withAnimation(.snappy(duration: 0.25, extraBounce: 0),
                                          completionCriteria: .logicallyComplete) {
                                excessTabWidth = containerWidhtForEachTab * CGFloat(index - activeIndex)
                            } completion: {
                                withAnimation(.snappy(duration: 0.25, extraBounce: 0)) {
                                    minX = containerWidhtForEachTab * CGFloat(index)
                                    excessTabWidth = 0
                                }
                            }
                        }
                    }
                    .background(alignment: .leading) {
                        if tabs.first == tab {
                            GeometryReader { proxy in
                                let size = proxy.size
                                
                                indicatorView(size)
                                    .frame(width: size.width + (excessTabWidth < 0 ? -excessTabWidth : excessTabWidth),
                                           height: size.height)
                                    .frame(width: size.width, alignment: excessTabWidth < 0 ? .trailing : .leading)
                                    .offset(x: minX)
                            }
                        }
                    }
                }
            }
        }
        .frame(height: height)
    }
}

#Preview {
    FeedView()
}
