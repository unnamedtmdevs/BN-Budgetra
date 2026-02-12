//
//  FinancialGoal.swift
//  BN-Budgetra
//
//  Financial goals model
//

import Foundation

struct FinancialGoal: Identifiable, Codable {
    var id: UUID
    var title: String
    var targetAmount: Double
    var currentAmount: Double
    var deadline: Date
    var category: GoalCategory
    
    var progress: Double {
        guard targetAmount > 0 else { return 0 }
        return min((currentAmount / targetAmount) * 100, 100)
    }
    
    var remainingAmount: Double {
        max(targetAmount - currentAmount, 0)
    }
    
    init(id: UUID = UUID(), title: String, targetAmount: Double, currentAmount: Double = 0, deadline: Date, category: GoalCategory) {
        self.id = id
        self.title = title
        self.targetAmount = targetAmount
        self.currentAmount = currentAmount
        self.deadline = deadline
        self.category = category
    }
}

enum GoalCategory: String, CaseIterable, Codable {
    case savings = "Savings"
    case emergency = "Emergency Fund"
    case investment = "Investment"
    case purchase = "Major Purchase"
    case debt = "Debt Payoff"
    case retirement = "Retirement"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .savings: return "banknote"
        case .emergency: return "cross.case"
        case .investment: return "chart.line.uptrend.xyaxis"
        case .purchase: return "cart"
        case .debt: return "creditcard"
        case .retirement: return "figure.walk"
        case .other: return "star"
        }
    }
}
