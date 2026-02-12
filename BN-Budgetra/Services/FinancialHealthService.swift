//
//  FinancialHealthService.swift
//  BN-Budgetra
//
//  Service for calculating Financial Health Score
//

import Foundation

class FinancialHealthService {
    static let shared = FinancialHealthService()
    
    private let dataService = DataService.shared
    
    // MARK: - Financial Health Score (0-100)
    func calculateHealthScore() -> Int {
        var score: Double = 0
        
        // 1. Spending Habits (30 points)
        score += calculateSpendingScore()
        
        // 2. Savings Rate (25 points)
        score += calculateSavingsScore()
        
        // 3. Budget Adherence (20 points)
        score += calculateBudgetScore()
        
        // 4. Investment Performance (15 points)
        score += calculateInvestmentScore()
        
        // 5. Goal Progress (10 points)
        score += calculateGoalScore()
        
        return min(Int(score), 100)
    }
    
    // MARK: - Component Scores
    
    private func calculateSpendingScore() -> Double {
        let monthlyIncome = dataService.monthlyIncome
        guard monthlyIncome > 0 else { return 15 }
        
        let currentMonth = Date().startOfMonth
        let monthlyExpenses = dataService.getTotalExpenses(from: currentMonth, to: Date())
        
        let spendingRatio = monthlyExpenses / monthlyIncome
        
        if spendingRatio <= 0.5 {
            return 30
        } else if spendingRatio <= 0.7 {
            return 25
        } else if spendingRatio <= 0.9 {
            return 15
        } else {
            return 5
        }
    }
    
    private func calculateSavingsScore() -> Double {
        let monthlyIncome = dataService.monthlyIncome
        guard monthlyIncome > 0 else { return 10 }
        
        let currentMonth = Date().startOfMonth
        let monthlyExpenses = dataService.getTotalExpenses(from: currentMonth, to: Date())
        let potentialSavings = monthlyIncome - monthlyExpenses
        
        if potentialSavings <= 0 {
            return 0
        }
        
        let savingsRate = (potentialSavings / monthlyIncome) * 100
        
        if savingsRate >= 20 {
            return 25
        } else if savingsRate >= 15 {
            return 20
        } else if savingsRate >= 10 {
            return 15
        } else if savingsRate >= 5 {
            return 10
        } else {
            return 5
        }
    }
    
    private func calculateBudgetScore() -> Double {
        let budgets = dataService.budgets
        guard !budgets.isEmpty else { return 10 }
        
        var totalScore: Double = 0
        
        for budget in budgets {
            let spent = dataService.getBudgetSpent(for: budget)
            let percentage = (spent / budget.limit) * 100
            
            if percentage <= 80 {
                totalScore += 1
            } else if percentage <= 100 {
                totalScore += 0.5
            }
        }
        
        let averageScore = totalScore / Double(budgets.count)
        return averageScore * 20
    }
    
    private func calculateInvestmentScore() -> Double {
        let investments = dataService.investments
        guard !investments.isEmpty else { return 7 }
        
        let totalReturn = dataService.getTotalInvestmentReturn()
        let totalInitial = investments.reduce(0) { $0 + $1.initialAmount }
        
        guard totalInitial > 0 else { return 7 }
        
        let returnPercentage = (totalReturn / totalInitial) * 100
        
        if returnPercentage >= 10 {
            return 15
        } else if returnPercentage >= 5 {
            return 12
        } else if returnPercentage >= 0 {
            return 10
        } else if returnPercentage >= -5 {
            return 7
        } else {
            return 3
        }
    }
    
    private func calculateGoalScore() -> Double {
        let goals = dataService.financialGoals
        guard !goals.isEmpty else { return 5 }
        
        let totalProgress = goals.reduce(0.0) { $0 + $1.progress }
        let averageProgress = totalProgress / Double(goals.count)
        
        return (averageProgress / 100) * 10
    }
    
    // MARK: - Health Category
    func getHealthCategory(for score: Int) -> (title: String, description: String, color: String) {
        switch score {
        case 90...100:
            return ("Excellent", "Your financial health is outstanding!", "00C853")
        case 75..<90:
            return ("Good", "You're managing your finances well", "64DD17")
        case 60..<75:
            return ("Fair", "Room for improvement in your finances", "F8C029")
        case 40..<60:
            return ("Needs Work", "Focus on improving spending habits", "FFA726")
        default:
            return ("Poor", "Time to reassess your financial strategy", "FF5252")
        }
    }
    
    // MARK: - Recommendations
    func getRecommendations() -> [String] {
        var recommendations: [String] = []
        let monthlyIncome = dataService.monthlyIncome
        
        if monthlyIncome > 0 {
            let currentMonth = Date().startOfMonth
            let monthlyExpenses = dataService.getTotalExpenses(from: currentMonth, to: Date())
            let spendingRatio = monthlyExpenses / monthlyIncome
            
            if spendingRatio > 0.8 {
                recommendations.append("Reduce monthly spending to improve savings")
            }
        }
        
        if dataService.budgets.isEmpty {
            recommendations.append("Create budgets to track spending by category")
        }
        
        if dataService.investments.isEmpty {
            recommendations.append("Consider starting an investment portfolio")
        }
        
        if dataService.financialGoals.isEmpty {
            recommendations.append("Set financial goals to stay motivated")
        }
        
        let currentMonth = Date().startOfMonth
        if dataService.getExpenses(from: currentMonth, to: Date()).isEmpty {
            recommendations.append("Start tracking your expenses regularly")
        }
        
        return recommendations
    }
}
