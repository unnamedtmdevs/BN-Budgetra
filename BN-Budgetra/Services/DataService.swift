//
//  DataService.swift
//  BN-Budgetra
//
//  Data persistence service
//

import Foundation
import Combine

class DataService: ObservableObject {
    static let shared = DataService()
    
    // MARK: - Published Properties
    @Published var expenses: [Expense] = []
    @Published var investments: [Investment] = []
    @Published var budgets: [Budget] = []
    @Published var financialGoals: [FinancialGoal] = []
    
    @Published var hasCompletedOnboarding: Bool {
        didSet {
            userDefaults.set(hasCompletedOnboarding, forKey: Keys.hasCompletedOnboarding)
        }
    }
    
    @Published var monthlyIncome: Double {
        didSet {
            userDefaults.set(monthlyIncome, forKey: Keys.monthlyIncome)
        }
    }
    
    @Published var savingsGoal: Double {
        didSet {
            userDefaults.set(savingsGoal, forKey: Keys.savingsGoal)
        }
    }
    
    // MARK: - UserDefaults Keys
    private enum Keys {
        static let expenses = "expenses"
        static let investments = "investments"
        static let budgets = "budgets"
        static let financialGoals = "financialGoals"
        static let hasCompletedOnboarding = "hasCompletedOnboarding"
        static let monthlyIncome = "monthlyIncome"
        static let savingsGoal = "savingsGoal"
    }
    
    private let userDefaults = UserDefaults.standard
    
    init() {
        hasCompletedOnboarding = userDefaults.bool(forKey: Keys.hasCompletedOnboarding)
        monthlyIncome = userDefaults.double(forKey: Keys.monthlyIncome)
        savingsGoal = userDefaults.double(forKey: Keys.savingsGoal)
        loadData()
    }
    
    // MARK: - Load Data
    private func loadData() {
        expenses = load([Expense].self, forKey: Keys.expenses)
        investments = load([Investment].self, forKey: Keys.investments)
        budgets = load([Budget].self, forKey: Keys.budgets)
        financialGoals = load([FinancialGoal].self, forKey: Keys.financialGoals)
    }
    
    private func load<T: Decodable>(_ type: T.Type, forKey key: String) -> T {
        guard let data = userDefaults.data(forKey: key) else {
            return ([] as? T) ?? (T.self as! T)
        }
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            print("Error decoding \(key): \(error)")
            return ([] as? T) ?? (T.self as! T)
        }
    }
    
    // MARK: - Save Data
    private func save<T: Encodable>(_ data: T, forKey key: String) {
        do {
            let encoded = try JSONEncoder().encode(data)
            userDefaults.set(encoded, forKey: key)
        } catch {
            print("Error encoding \(key): \(error)")
        }
    }
    
    // MARK: - Expense Methods
    func addExpense(_ expense: Expense) {
        expenses.append(expense)
        save(expenses, forKey: Keys.expenses)
    }
    
    func updateExpense(_ expense: Expense) {
        if let index = expenses.firstIndex(where: { $0.id == expense.id }) {
            expenses[index] = expense
            save(expenses, forKey: Keys.expenses)
        }
    }
    
    func deleteExpense(_ expense: Expense) {
        expenses.removeAll { $0.id == expense.id }
        save(expenses, forKey: Keys.expenses)
    }
    
    func getExpenses(for category: ExpenseCategory? = nil, from startDate: Date? = nil, to endDate: Date? = nil) -> [Expense] {
        var filtered = expenses
        
        if let category = category {
            filtered = filtered.filter { $0.category == category }
        }
        
        if let startDate = startDate {
            filtered = filtered.filter { $0.date >= startDate }
        }
        
        if let endDate = endDate {
            filtered = filtered.filter { $0.date <= endDate }
        }
        
        return filtered.sorted { $0.date > $1.date }
    }
    
    // MARK: - Investment Methods
    func addInvestment(_ investment: Investment) {
        investments.append(investment)
        save(investments, forKey: Keys.investments)
    }
    
    func updateInvestment(_ investment: Investment) {
        if let index = investments.firstIndex(where: { $0.id == investment.id }) {
            investments[index] = investment
            save(investments, forKey: Keys.investments)
        }
    }
    
    func deleteInvestment(_ investment: Investment) {
        investments.removeAll { $0.id == investment.id }
        save(investments, forKey: Keys.investments)
    }
    
    // MARK: - Budget Methods
    func addBudget(_ budget: Budget) {
        budgets.append(budget)
        save(budgets, forKey: Keys.budgets)
    }
    
    func updateBudget(_ budget: Budget) {
        if let index = budgets.firstIndex(where: { $0.id == budget.id }) {
            budgets[index] = budget
            save(budgets, forKey: Keys.budgets)
        }
    }
    
    func deleteBudget(_ budget: Budget) {
        budgets.removeAll { $0.id == budget.id }
        save(budgets, forKey: Keys.budgets)
    }
    
    func getBudgetSpent(for budget: Budget) -> Double {
        let budgetExpenses = getExpenses(for: budget.category, from: budget.startDate, to: budget.endDate)
        return budgetExpenses.reduce(0) { $0 + $1.amount }
    }
    
    // MARK: - Financial Goal Methods
    func addFinancialGoal(_ goal: FinancialGoal) {
        financialGoals.append(goal)
        save(financialGoals, forKey: Keys.financialGoals)
    }
    
    func updateFinancialGoal(_ goal: FinancialGoal) {
        if let index = financialGoals.firstIndex(where: { $0.id == goal.id }) {
            financialGoals[index] = goal
            save(financialGoals, forKey: Keys.financialGoals)
        }
    }
    
    func deleteFinancialGoal(_ goal: FinancialGoal) {
        financialGoals.removeAll { $0.id == goal.id }
        save(financialGoals, forKey: Keys.financialGoals)
    }
    
    // MARK: - Analytics
    func getTotalExpenses(from startDate: Date? = nil, to endDate: Date? = nil) -> Double {
        getExpenses(from: startDate, to: endDate).reduce(0) { $0 + $1.amount }
    }
    
    func getCategoryExpenses(from startDate: Date? = nil, to endDate: Date? = nil) -> [ExpenseCategory: Double] {
        let expenses = getExpenses(from: startDate, to: endDate)
        var categoryTotals: [ExpenseCategory: Double] = [:]
        
        for expense in expenses {
            categoryTotals[expense.category, default: 0] += expense.amount
        }
        
        return categoryTotals
    }
    
    func getTotalInvestmentValue() -> Double {
        investments.reduce(0) { $0 + $1.currentValue }
    }
    
    func getTotalInvestmentReturn() -> Double {
        investments.reduce(0) { $0 + $1.returnAmount }
    }
    
    // MARK: - Reset All Data
    func resetAllData() {
        expenses = []
        investments = []
        budgets = []
        financialGoals = []
        
        save(expenses, forKey: Keys.expenses)
        save(investments, forKey: Keys.investments)
        save(budgets, forKey: Keys.budgets)
        save(financialGoals, forKey: Keys.financialGoals)
        
        hasCompletedOnboarding = false
        monthlyIncome = 0
        savingsGoal = 0
    }
}
