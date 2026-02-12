//
//  Expense.swift
//  BN-Budgetra
//
//  Expense model
//

import Foundation

struct Expense: Identifiable, Codable {
    var id: UUID
    var amount: Double
    var category: ExpenseCategory
    var note: String
    var date: Date
    
    init(id: UUID = UUID(), amount: Double, category: ExpenseCategory, note: String, date: Date = Date()) {
        self.id = id
        self.amount = amount
        self.category = category
        self.note = note
        self.date = date
    }
}
