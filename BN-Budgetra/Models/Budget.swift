//
//  Budget.swift
//  BN-Budgetra
//
//  Budget model
//

import Foundation

struct Budget: Identifiable, Codable {
    var id: UUID
    var category: ExpenseCategory
    var limit: Double
    var period: BudgetPeriod
    var startDate: Date
    var alertThreshold: Double
    
    var endDate: Date {
        switch period {
        case .weekly:
            return startDate.adding(days: 7)
        case .monthly:
            return startDate.adding(months: 1)
        case .yearly:
            return startDate.adding(months: 12)
        }
    }
    
    init(id: UUID = UUID(), category: ExpenseCategory, limit: Double, period: BudgetPeriod, startDate: Date = Date(), alertThreshold: Double = 80.0) {
        self.id = id
        self.category = category
        self.limit = limit
        self.period = period
        self.startDate = startDate
        self.alertThreshold = alertThreshold
    }
}

enum BudgetPeriod: String, CaseIterable, Codable {
    case weekly = "Weekly"
    case monthly = "Monthly"
    case yearly = "Yearly"
}
