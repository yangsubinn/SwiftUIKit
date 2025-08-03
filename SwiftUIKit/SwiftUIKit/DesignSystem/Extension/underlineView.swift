//
//  underlineView.swift
//  SwiftUIKit
//
//  Created by 양수빈 on 2023/07/21.
//

import SwiftUI

struct UnderlineView: ViewModifier {
    let spacing: CGFloat
    let height: CGFloat
    let color: Color
    let padding: CGFloat
    
    init(spacing: CGFloat, height: CGFloat, color: Color, padding: CGFloat) {
        self.spacing = spacing
        self.height = height
        self.color = color
        self.padding = padding
    }
    
    func body(content: Content) -> some View {
        VStack(spacing: spacing) {
            content
            Rectangle()
                .frame(height: height)
                .padding(.horizontal, padding)
                .foregroundColor(color)
        }
    }
}

extension View {
    func underlined(spacing: CGFloat = 3,
                    height: CGFloat = 10,
                    color: Color = .gray,
                    padding: CGFloat = 0) -> some View {
        self.modifier(UnderlineView(spacing: spacing, height: height, color: color, padding: padding))
    }
}

struct Underline_Preview: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            Text("안녕하세요")
                .underlined()
            
            Text("안녕하세요")
                .underlined()
            
            Text("안녕하세요")
                .underlined()
            
            Text("안녕하세요")
                .underlined()
        }
    }
}


