//
//  PrimaryButton.swift
//  TaskFlow
//
//  Created by mac on 30.09.2026.
//

import SwiftUI

struct CustomButton: View {
    @State private var primaryBackgroundColor: Color = Color("PrimaryDay")
    @State private var primaryForegroundColor: Color = Color("GreyShine")
    
    @State private var secondaryBackgroundColor: Color = Color("PrimaryMorning")
    @State private var secondaryForegroundColor: Color = Color("PrimaryDay")
    
    enum ButtonVariant {
        case primary
        case secondary
    }
    
    let action: () -> Void
    let buttonVariant: ButtonVariant
    let iconOnly: Bool
    let text: String
    let width: CGFloat
    
    var body: some View {
        switch buttonVariant {
        case .primary:
            if iconOnly {
                Image("chevronRight")
                    .font(Font.custom("Commissioner-Bold", size: 16.0))
                    .foregroundStyle(primaryForegroundColor)
                    .background(
                        RoundedRectangle(cornerRadius: 12.0)
                            .frame(width: 56.0, height: 56.0)
                            .foregroundStyle(primaryBackgroundColor)
                    )
                    .onTapGesture {
                        Task {
                            withAnimation(.easeIn(duration: 0.16)) {
                                primaryBackgroundColor = Color("PrimaryDayLate")
                            }
                            
                            try? await Task.sleep(for: .seconds(0.16))
                            
                            action()
                            
                            withAnimation(.easeIn(duration: 0.16)) {
                                primaryBackgroundColor = Color("PrimaryDay")
                            }
                        }
                    }
            } else {
                Text(text)
                    .font(Font.custom("Commissioner-Bold", size: 16.0))
                    .foregroundStyle(primaryForegroundColor)
                    .background(
                        RoundedRectangle(cornerRadius: 12.0)
                            .frame(width: width, height: 56.0)
                            .foregroundStyle(primaryBackgroundColor)
                    )
                    .onTapGesture {
                        Task {
                            withAnimation(.easeIn(duration: 0.16)) {
                                primaryBackgroundColor = Color("PrimaryDayLate")
                            }
                            
                            try? await Task.sleep(for: .seconds(0.16))
                            
                            action()
                            
                            withAnimation(.easeIn(duration: 0.16)) {
                                primaryBackgroundColor = Color("PrimaryDay")
                            }
                        }
                    }
            }
        case .secondary:
            if iconOnly {
                Image("chevronRight")
                    .font(Font.custom("Commissioner-Bold", size: 16.0))
                    .foregroundStyle(primaryForegroundColor)
                    .background(
                        RoundedRectangle(cornerRadius: 12.0)
                            .frame(width: 56.0, height: 56.0)
                            .foregroundStyle(primaryBackgroundColor)
                    )
                    .onTapGesture {
                        Task {
                            withAnimation(.easeIn(duration: 0.16)) {
                                primaryBackgroundColor = Color("PrimaryDayLate")
                            }
                            
                            try? await Task.sleep(for: .seconds(0.16))
                            
                            action()
                            
                            withAnimation(.easeIn(duration: 0.16)) {
                                primaryBackgroundColor = Color("PrimaryDay")
                            }
                        }
                    }
            } else {
                Text(text)
                    .font(Font.custom("Commissioner-Bold", size: 16.0))
                    .foregroundStyle(secondaryForegroundColor)
                    .background(
                        RoundedRectangle(cornerRadius: 12.0)
                            .frame(width: width, height: 56.0)
                            .foregroundStyle(secondaryBackgroundColor)
                    )
                    .onTapGesture {
                        Task {
                            withAnimation(.easeIn(duration: 0.16)) {
                                secondaryBackgroundColor = Color("PrimaryDayEarly")
                            }
                            
                            try? await Task.sleep(for: .seconds(0.16))
                            
                            action()
                            
                            withAnimation(.easeIn(duration: 0.16)) {
                                secondaryBackgroundColor = Color("PrimaryMorning")
                            }
                        }
                    }
                }
            }
        }
    }

#Preview {
    CustomButton(action: {  }, buttonVariant: .primary, iconOnly: false, text: "Продолжить", width: 248.0)
}
