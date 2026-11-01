//
//  Model.swift
//  TaskFlow
//
//  Created by mac on 29.09.2026.
//
import SwiftUI
import Foundation

@Observable
class OnboardingModel {
    let image: String
    let title: String
    let description: String
    let lastScreen: Bool
    
    init(image: String, title: String, description: String, lastScreen: Bool) {
        self.image = image
        self.title = title
        self.description = description
        self.lastScreen = lastScreen
    }
}
