//
//  App.swift
//  TaskFlow
//
//  Created by mac on 04.11.2026.
//

import SwiftUI


struct SegmentModel: Hashable {
    let value: String
}

struct SegmentView: View {
    let text = TextStyle()
    let segmentModel: SegmentModel
    @Binding var controlData: SegmentModel
    var textColor: String {
        if segmentModel == controlData {
            return "PrimaryDay"
        }
        
        return "GreyNight"
    }
    
    var body: some View {
        
        ZStack {
            if controlData == segmentModel {
                RoundedRectangle(cornerRadius: 8.0)
                    .stroke()
                    .foregroundStyle(Color("PrimaryDay"))
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 8.0)
                            .foregroundStyle(Color("GreyShine"))
                    )
            }
            
            text.s2(segmentModel.value)
                .foregroundStyle(Color(textColor))
                .frame(height: 44.0)
                .frame(maxWidth: .infinity)
            }
        .onTapGesture {
            controlData = segmentModel
            print(controlData)
        }
    }
}

struct SegmentedControlView: View {
    @Binding var controlData: SegmentModel
    let segmentsData: [SegmentModel]
    let width: CGFloat
    
    var body: some View {
        ZStack {
                RoundedRectangle(cornerRadius: 8.0)
                    .stroke()
                    .foregroundStyle(Color("GreyMorning"))
                
                HStack(spacing: 0) {
                    ForEach(segmentsData, id: \.self) { segment in
                        SegmentView(segmentModel: segment, controlData: $controlData)
                    }
                }
            }
            .frame(width: width, height: 44.0)
        }
    }

//#Preview {
//    SegmentedControlView(controlData: $controlData),
//    segmentsData: [
//        SegmentModel(value: "за 5 минут"),
//        SegmentModel(value: "за 10 минут"),
//        SegmentModel(value: "за 15 минут")
//    ], width: 375.0)
//}
