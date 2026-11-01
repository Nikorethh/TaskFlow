//
//  SectionView.swift
//  TaskFlow
//
//  Created by mac on 29.09.2026.
//

import SwiftUI

struct SectionViewActive: View {
    @State private var sectionPosition: CGFloat = 0
    
    var body: some View {
        ZStack {
            GeometryReader { geometry in
                RoundedRectangle(cornerRadius: 16.0)
                    .frame(height: 4.0)
                    .foregroundStyle(Color("PrimaryDayEarly"))
                
                RoundedRectangle(cornerRadius: 16.0)
                    .frame(height: 4.0)
                    .frame(width: geometry.size.width * sectionPosition)
                    .foregroundStyle(Color("PrimaryDay"))
                
            }
        }
        .frame(height: 4.0)
        
        .onAppear {
            withAnimation(.easeIn(duration: 10.0)) {
                sectionPosition += 1.0
            }
        }
    }
}

struct SectionViewComplete: View {
    @State private var sectionPosition: CGFloat = 0
    
    var body: some View {
        GeometryReader { geometry in
            RoundedRectangle(cornerRadius: 16.0)
                .frame(height: 4.0)
                .foregroundStyle(Color("PrimaryDay"))
        }
    }
}
    
    struct SectionViewInactive: View {
        @State private var sectionPosition: CGFloat = 0
        
        var body: some View {
            RoundedRectangle(cornerRadius: 16.0)
                .frame(height: 4.0)
                .foregroundStyle(Color("PrimaryDayEarly"))
        }
    }
    
    
#Preview {
    SectionViewInactive()
    SectionViewActive()
    SectionViewComplete()
}
    
