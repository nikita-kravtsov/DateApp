//
//  ColoredTextView.swift
//  Test_Growire_Solutions
//
//  Created by Никита on 9.09.25.
//

import SwiftUI

struct ColoredTextView: View {
    var text: String
    var color: Color
    let indicesToColor: [Int]
    var body: some View {
        let words = text.components(separatedBy: .whitespacesAndNewlines)
            .filter { !$0.isEmpty }
        return words.enumerated().reduce(Text("")) { (result, item) in
            var text = result
            if indicesToColor.contains(item.offset) {
                text = text + Text(item.element).foregroundColor(color)
            } else {
                text = text + Text(item.element)
            }
            if item.offset < words.count - 1 {
                text = text + Text(" ")
            }
            return text
        }
    }
}
