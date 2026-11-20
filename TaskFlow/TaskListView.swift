//
//  TaskListView.swift
//  TaskFlow
//
//  Created by mac on 07.11.2026.
//

import SwiftUI

struct TaskListView: View {
    let text = TextStyle()
    @State private var isShowingSheet: Bool = false
    
    var body: some View {
        ZStack(alignment: .bottom) {
            VStack {
                Rectangle()
                    .foregroundStyle(Color("GreyShine"))
                    .frame(height: 176.0)
                
                ScrollView {
                    Image("homeScreen")
                    
                    VStack(spacing: 12.0) {
                        text.h1("Место для выших побед")
                            .foregroundStyle(Color("GreyNight"))
                        
                        text.s2("""
                                Каждая выполненная задача — шаг к цели. 
                                Начните с малого!
                                """)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color("GreyDay"))
                        
                    }
                }
                
                .overlay(
                    VStack {
                        Spacer()
                        
                        HStack {
                            Spacer()
                            
                            Button("Add") {
                                withAnimation {
                                    isShowingSheet.toggle()
                                }
                            }
                            .buttonStyle(
                                AppButton(
                                    appearance: .standard,
                                    variant: .primary,
                                    iconOnly: true,
                                    width: nil,
                                    image: "plus")
                            )
                        }
                        .padding(.trailing, 12.0)
                    }
                        .frame(maxWidth: .infinity)
                )
            }
            .background(Color("GreyShine"))
            .padding(.horizontal, 16.0)
            
            Rectangle()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .foregroundStyle(Color("GreyNight").opacity(isShowingSheet ? 0.2 : 0))
            
                AddTaskView(data: AddTaskViewModel(
                    segmentsData: [
                        SegmentModel(value: "за 15 минут"),
                        SegmentModel(value: "за 30 минут"),
                        SegmentModel(value: "за 60 минут")
                    ], arrayOfDropdownData: [
                        DropdownCellModel(
                            icon: IconModel(color: "RedDay", iconName: "flag"),
                            text: "Высокий"
                        ),
                        
                        DropdownCellModel(
                            icon: IconModel(color: "YellowDay", iconName: "flag"),
                            text: "Средний"
                        ),
                        
                        DropdownCellModel(
                            icon: IconModel(color: "GreenDay", iconName: "flag"),
                            text: "Низкий"
                        ),
                        
                        DropdownCellModel(
                            icon: IconModel(color: "GreyMorning", iconName: "flag"),
                            text: "Нет приоритета"
                        )
                    ]
                ), isShowingSheet: $isShowingSheet
                )
                .offset(y: isShowingSheet ? 0 : 1000.0)
        }
    }
}

#Preview {
    TaskListView()
}
