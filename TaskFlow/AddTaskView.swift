//
//  AddTaskView.swift
//  TaskFlow
//
//  Created by mac on 06.11.2026.
//

import SwiftUI

struct AddTaskViewModel {
    let segmentsData: [SegmentModel]
    let arrayOfDropdownData: [DropdownCellModel]
}

struct AddTaskView: View {
    let text = TextStyle()
    let data: AddTaskViewModel
    @State var isOn: Bool = false
    @State var label: String = ""
    
    @State var controlData = SegmentModel(value: "за 15 минут")
    @State var pickerData = DropdownCellModel(
        icon: IconModel(color: "GreyMorning", iconName: "flag"),
        text: "Нет приоритета"
    )
    
    @Binding var isShowingSheet: Bool
    
    var body: some View {
        VStack {
            HStack {
                text.h1("Новая задача")
                
                Spacer()
                
                Button("Close") {
                    withAnimation {
                        isShowingSheet = false
                    }
                }
                .buttonStyle(AppButton(
                    appearance: .standard,
                    variant: .secondary,
                    iconOnly: true,
                    width: nil,
                    image: "cross"))
            }
            .padding(.top, 12.0)
            
            AppTextField(
                title: "Название задачи",
                icon: nil,
                label: $label
            )
            
            AddDateView()
                .zIndex(2)
                .padding(.top, 8.0)
            
            VStack {
                HStack(spacing: 6.0) {
                    Image("clock")
                        .resizable()
                        .foregroundStyle(Color("GreyNight"))
                        .frame(width: 18.0, height: 18.0)
                    
                    text.s2("Указать время")
                    
                    Spacer()
                    
                    Toggle("", isOn: $isOn)
                        .labelsHidden()
                        .toggleStyle(AppToggle())
                }
                
                if isOn {
                    TimeSelectorView()
                        .transition(.move(edge: .top))
                }
            }
            .padding(.top, 2.0)
            .zIndex(isOn ? 2 : 0)
            
            VStack(spacing: 16.0) {
                HStack(spacing: 6.0) {
                    Image("notifications")
                        .resizable()
                        .foregroundStyle(Color("GreyNight"))
                        .frame(width: 18.0, height: 18.0)
                    
                    text.s2("Напомнить")
                    
                    Spacer()
                }
                
                GeometryReader { geo in
                    SegmentedControlView(
                        controlData: $controlData,
                        segmentsData: data.segmentsData,
                        width: geo.size.width)
                }
                .frame(height: 44.0)
            }
            .padding(.top, 16.0)
            
            HStack {
                text.s2("Приоритет")
                
                Spacer()
                
                DropdownView(
                    arrayOfData: data.arrayOfDropdownData,
                    pickerData: pickerData,
                    width: 196.0,
                    isOnTop: true
                )
            }
            .padding(.top, 16.0)
            .zIndex(1)
            
            Button("Добавить") {
                
            }
            .buttonStyle(AppButton(
                appearance: .standard,
                variant: .primary,
                iconOnly: false,
                width: .infinity,
                image: nil)
            )
            .padding(.top, 16.0)
        }
        .padding(.horizontal, 16.0)
        .background(UnevenRoundedRectangle(
            topLeadingRadius: 12.0,
            bottomLeadingRadius: 0,
            bottomTrailingRadius: 0,
            topTrailingRadius: 12.0)
            .foregroundStyle(Color("GreyShine"))
        )
    }
}


#Preview {
    @State var isShowingSheet: Bool = true
    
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
}
