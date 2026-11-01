//
//  OnboardingViewModel.swift
//  TaskFlow
//
//  Created by mac on 01.10.2026.
//

import Foundation

class OnboardingViewModel {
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
}
