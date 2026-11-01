//
//  ContentView.swift
//  TaskFlow
//
//  Created by mac on 29.09.2026.
//

import SwiftUI

struct ContentView: View {
    enum Position {
        case left
        case center
        case right
    }
    
    @State private var sectionPosition: Position = .left
    @State private var showingAlert: Bool = false
    @State private var notficationPermission: Bool = false
    @State private var screenIndex: Int = 0
    @State private var openNewScreen: Bool = false
    
    let viewModels: [OnboardingModel] = [OnboardingModel(
        image: "onboardingGoal",
        title: "Время творить чудеса!",
        description: """
                    Добавьте свою первую цель и начните свой путь 
                    к успеху. Даже маленькие шаги приводят 
                    к большим результатам
                    """,
        lastScreen: false
    ),
                                         
                                         OnboardingModel(
                                            image: "onboardingNotification",
                                            title: "Ничего не забудьте",
                                            description: """
                    Получайте уведомления о предстоящих задачах. 
                    Теперь вы всегда знаете, что делать дальше.              
                    """,
                                            lastScreen: false
                                            
                                         ),
                                         
                                         OnboardingModel(
                                            image: "onboardingProgress",
                                            title: "Уровень за уровнем",
                                            description: """
                    Выполняй задачи, зарабатывай опыт и 
                    прокачивай свою продуктивность.                   
                    """,
                                            lastScreen: true
                                         )
    ]
    
    @State private var index: Int = 0
    
    var body: some View {
        VStack {
            HStack(alignment: .top) {
                switch sectionPosition {
                case .left:
                    SectionViewActive()
                    SectionViewInactive()
                    SectionViewInactive()
                case .center:
                    SectionViewComplete()
                    SectionViewActive()
                    SectionViewInactive()
                case .right:
                    SectionViewComplete()
                    SectionViewComplete()
                    SectionViewActive()
                }
            }
            .frame(height: 4.0)
            .padding([.horizontal, .top], 16.0)
            
            OnboardingView(onboardingModel: viewModels[screenIndex], action: {
                    if screenIndex != 2 && screenIndex != 1 {
                        withAnimation(.spring(duration: 1.0)) {
                            screenIndex += 1 }
                    } else if screenIndex == 1 {
                        showingAlert = true
                    }
                    
                    if sectionPosition == .left {
                        sectionPosition = .center
                    } else if sectionPosition == .center && notficationPermission == false {
                        sectionPosition = .center
                    } else {
                        sectionPosition = .right
                    }
            })
            .alert("“TaskFlow” Would Like to Send You Notififcations", isPresented: $showingAlert) {
                Button(action: {
                    
                }, label: {
                    Text("Don't Allow")
                })
                
                Button(action: {
                    showingAlert = false
                    notficationPermission = true
                    screenIndex = 2
                    sectionPosition = .right
                }, label: {
                    Text("Allow")
                        .bold()
                })
            } message: {
                Text("""
                Notifications may include alerts, 
                sounds, and icon badges. These can 
                be configured in Settings.
                """)
            }
        }
        .onAppear {
            Task {
                if openNewScreen == false {
                    try? await Task.sleep(for: .seconds(10.0))
                    openNewScreen = true
                    
                    if openNewScreen {
                        screenIndex += 1
                        sectionPosition = .center
                        openNewScreen = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
