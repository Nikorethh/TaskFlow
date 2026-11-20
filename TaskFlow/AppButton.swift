//
//  CustomButtonStyles.swift
//  TaskFlow
//
//  Created by mac on 20.10.2026.
//

import SwiftUI

struct ExampleView: View {
    var body: some View {
        Button("Tap me") {
            print("Button Tapped")
        }
        .buttonStyle(AppButton(
            appearance: .standard,
            variant: .secondary,
            iconOnly: true,
            width: nil,
            image: "chevronRight"))
        .disabled(false)
    }
}

struct AppButton: ButtonStyle {
    enum ButtonAppearance {
        case standard
        case destructive
    }
    
    let appearance: ButtonAppearance
    
    enum ButtonVariant {
        case primary
        case secondary
    }
    
    let variant: ButtonVariant
    let iconOnly: Bool
    let width: CGFloat?
    
    @Environment(\.isEnabled) var isEnabled
    let image: String?
    
    func makeBody(configuration: Configuration) -> some View {
        switch iconOnly {
        case false:
            configuration.label
                .font(Font.custom("Commissioner-Bold", size: 14.0))
                .foregroundStyle(defineFGColor(
                    appearance: appearance,
                    variant: variant,
                    isPressed: configuration.isPressed,
                    isEnabled: isEnabled))
                .frame(height: 56.0)
                .frame(maxWidth: width)
                .padding(.horizontal, 56.0)
                .background(
                    RoundedRectangle(cornerRadius: 12.0)
                        .foregroundStyle(defineBGColor(
                            appearance: appearance,
                            variant: variant,
                            isPressed: configuration.isPressed,
                            isEnabled: isEnabled))
                )
                .scaleEffect(configuration.isPressed ? 0.82 : 1.0)
                .animation(.spring, value: configuration.isPressed)
        case true:
            Image(image ?? "placeholder")
                .resizable()
                .foregroundStyle(defineFGColor(
                    appearance: appearance,
                    variant: variant,
                    isPressed: configuration.isPressed,
                    isEnabled: isEnabled))
                .frame(width: 20, height: 20)
                .scaledToFit()
                .frame(width: 56.0, height: 56.0)
                .background(
                    RoundedRectangle(cornerRadius: 12.0)
                        .foregroundStyle(defineBGColor(
                            appearance: appearance,
                            variant: variant,
                            isPressed: configuration.isPressed,
                            isEnabled: isEnabled))
                )
                .scaleEffect(configuration.isPressed ? 0.82 : 1.0)
                .animation(.spring, value: configuration.isPressed)
                
        }
    }
    
    private func defineBGColor(
        appearance: ButtonAppearance,
        variant: ButtonVariant,
        isPressed: Bool,
        isEnabled: Bool)
    -> Color {
        switch (appearance, variant, isEnabled) {
        case (.standard, .primary, true):
            return isPressed ? Color("PrimaryDayLate") : Color("PrimaryDay")
        case (.standard, .primary, false):
            return Color("GreyMorningEarly")
        case (.destructive, .primary, true):
            return isPressed ? Color("RedEvening") : Color("RedDay")
        case (.destructive, .primary, false):
            return Color("GreyMorningEarly")
        case (.standard, .secondary, true):
            return isPressed ? Color("PrimaryDayEarly") : Color("PrimaryMorning")
        case (.standard, .secondary, false):
            return Color("GreyMorningEarly")
        case (.destructive, .secondary, true):
            return isPressed ? Color("RedMorning") : Color("RedMorningEarly")
        case (.destructive, .secondary, false):
            return Color("GreyMorningEarly")
        }
    }
    
    private func defineFGColor(
        appearance: ButtonAppearance,
        variant: ButtonVariant,
        isPressed: Bool,
        isEnabled: Bool)
    -> Color {
        switch (appearance, variant, isEnabled) {
        case (.standard, .primary, true):
            return Color("GreyShine")
        case (.standard, .primary, false):
            return Color("GreyShine")
        case (.destructive, .primary, true):
            return Color("GreyShine")
        case (.destructive, .primary, false):
            return Color("GreyShine")
        case (.standard, .secondary, true):
            return Color("PrimaryDay")
        case (.standard, .secondary, false):
            return Color("GreyShine")
        case (.destructive, .secondary, true):
            return Color("RedDay")
        case (.destructive, .secondary, false):
            return Color("GreyShine")
        }
    }
}

#Preview {
    ExampleView()
}
