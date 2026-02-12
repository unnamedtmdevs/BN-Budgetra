//
//  Category.swift
//  BN-Budgetra
//
//  Expense and budget categories
//

import Foundation

enum ExpenseCategory: String, CaseIterable, Codable {
    case food = "Food & Dining"
    case transportation = "Transportation"
    case shopping = "Shopping"
    case entertainment = "Entertainment"
    case bills = "Bills & Utilities"
    case healthcare = "Healthcare"
    case education = "Education"
    case travel = "Travel"
    case groceries = "Groceries"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .food: return "fork.knife"
        case .transportation: return "car.fill"
        case .shopping: return "cart.fill"
        case .entertainment: return "tv.fill"
        case .bills: return "doc.text.fill"
        case .healthcare: return "heart.fill"
        case .education: return "book.fill"
        case .travel: return "airplane"
        case .groceries: return "basket.fill"
        case .other: return "ellipsis.circle.fill"
        }
    }
    
    var colorHex: String {
        switch self {
        case .food: return "FF6B6B"
        case .transportation: return "4ECDC4"
        case .shopping: return "45B7D1"
        case .entertainment: return "FFA07A"
        case .bills: return "98D8C8"
        case .healthcare: return "F7B731"
        case .education: return "5F27CD"
        case .travel: return "00D2D3"
        case .groceries: return "54A0FF"
        case .other: return "A8A8A8"
        }
    }
}
