//
//  Text.swift
//  TaskFlow
//
//  Created by mac on 01.10.2026.
//

import SwiftUI

class TextStyle {
    func h1(_ text: String) -> some View {
        let fontSize: CGFloat = 24.0
        let lineHeight: CGFloat = 28.0
        
        return Text(text)
            .font(Font.custom("Commissioner-Bold", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    func h2(_ text: String) -> some View {
        let fontSize: CGFloat = 18.0
        let lineHeight: CGFloat = 22.0
        
        return Text(text)
            .font(Font.custom("Commissioner-Bold", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    func h3(_ text: String) -> some View {
        let fontSize: CGFloat = 16.0
        let lineHeight: CGFloat = 20.0
        
        return Text(text)
            .font(Font.custom("Commissioner-Bold", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    func h4(_ text: String) -> some View {
        let fontSize: CGFloat = 14.0
        let lineHeight: CGFloat = 16.0
        
        return Text(text)
            .font(Font.custom("Commissioner-Bold", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    func h5(_ text: String) -> some View {
        let fontSize: CGFloat = 12.0
        let lineHeight: CGFloat = 14.0
        
        return Text(text)
            .font(Font.custom("Commissioner-Bold", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    func s1(_ text: String) -> some View {
        let fontSize: CGFloat = 16.0
        let lineHeight: CGFloat = 20.0

        
        return Text(text)
            .font(Font.custom("Onest-Medium", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    func s2(_ text: String) -> some View {
        let fontSize: CGFloat = 14.0
        let lineHeight: CGFloat = 18.0
        
        return Text(text)
            .font(Font.custom("Onest-Medium", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    func s3(_ text: String) -> some View {
        let fontSize: CGFloat = 12.0
        let lineHeight: CGFloat = 14.0
        
        return Text(text)
            .font(Font.custom("Onest-Medium", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    func p1(_ text: String) -> some View {
        let fontSize: CGFloat = 14.0
        let lineHeight: CGFloat = 22.0
        
        return Text(text)
            .font(Font.custom("Onest-Regular", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    func p2(_ text: String) -> some View {
        let fontSize: CGFloat = 12.0
        let lineHeight: CGFloat = 16.0
        
        return Text(text)
            .font(Font.custom("Onest-Regular", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
}
