//
//  ActionSheetView.swift
//  SwiftUIKit
//
//  Created by 양수빈 on 2023/08/28.
//

import SwiftUI

struct ActionSheetView<Action: View>: View {
    
    @Binding var isShowing: Bool
    private let action: () -> Action
    
    init(isShowing: Binding<Bool>, @ViewBuilder action: @escaping () -> Action) {
        self._isShowing = isShowing
        self.action = action
    }
    
    var body: some View {
        
        VStack(spacing: 15) {
            
            Spacer()
            
            // 액션 버튼
            VStack(spacing: 0) {
                action()
            }
            .buttonStyle(ActionButtonStyle())
            .frame(width: UIScreen.main.bounds.width - 40)
            .background(.white)
            .cornerRadius(8)
            
            // 취소 버튼
            Button("닫기") {
                isShowing = false
            }
            .buttonStyle(BasicButtonStyle())
        }
    }
}

struct BasicButtonStyle: ButtonStyle {
    
    private let foregroundColor: Color = .white
    private let backgroundColor: Color = .blue

    @Environment(\.isEnabled) private var isEnabled

    private func foregroundColor(_ isPressed: Bool) -> Color {
        foregroundColor.opacity(isPressed ? 0.5 : 1)
    }

    private func backgroundColor(_ isPressed: Bool) -> Color {
        backgroundColor.opacity(isPressed ? 0.5 : 1)
    }

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .semibold))
            .frame(width: UIScreen.main.bounds.width - 40, height: 54)
            .foregroundColor(foregroundColor(configuration.isPressed))
            .background(backgroundColor(configuration.isPressed))
            .cornerRadius(8)
    }
}

struct ActionButtonStyle: ButtonStyle {
    
    private let foregroundColor: Color = .black
    private let backgroundColor: Color = .white

    @Environment(\.isEnabled) private var isEnabled
    
    private func foregroundColor(_ isPressed: Bool, _ role: ButtonRole?) -> Color {
        if let role, role == .destructive {
            return Color.red
        } else {
            return foregroundColor.opacity(isPressed ? 0.5 : 1)
        }
    }

    private func backgroundColor(_ isPressed: Bool) -> Color {
        backgroundColor.opacity(isPressed ? 0.5 : 1)
    }

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .semibold))
            .frame(width: UIScreen.main.bounds.width - 80, height: 63)
            .foregroundColor(foregroundColor(configuration.isPressed, configuration.role))
            .background(backgroundColor(configuration.isPressed))
            .clipped()
    }
}

