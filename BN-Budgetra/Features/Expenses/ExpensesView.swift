//
//  ExpensesView.swift
//  BN-Budgetra
//
//  Main expenses tracking view
//

import SwiftUI

struct ExpensesView: View {
    @StateObject private var dataService = DataService.shared
    @State private var showAddExpense = false
    @State private var selectedPeriod: TimePeriod = .month
    
    var filteredExpenses: [Expense] {
        let now = Date()
        switch selectedPeriod {
        case .week:
            return dataService.getExpenses(from: now.adding(days: -7), to: now)
        case .month:
            return dataService.getExpenses(from: now.startOfMonth, to: now)
        case .year:
            return dataService.getExpenses(from: now.startOfYear, to: now)
        }
    }
    
    var totalExpenses: Double {
        filteredExpenses.reduce(0) { $0 + $1.amount }
    }
    
    var categoryData: [ExpenseCategory: Double] {
        dataService.getCategoryExpenses(from: periodStartDate, to: Date())
    }
    
    var periodStartDate: Date {
        let now = Date()
        switch selectedPeriod {
        case .week: return now.adding(days: -7)
        case .month: return now.startOfMonth
        case .year: return now.startOfYear
        }
    }
    
    var body: some View {
        ZStack {
            AppTheme.Colors.background1.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: AppTheme.Spacing.lg) {
                    VStack(spacing: AppTheme.Spacing.md) {
                        Text("Expense Insights")
                            .font(.system(size: AppTheme.FontSize.largeTitle, weight: .bold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Picker("Period", selection: $selectedPeriod) {
                            ForEach(TimePeriod.allCases, id: \.self) { period in
                                Text(period.rawValue).tag(period)
                            }
                        }
                        .pickerStyle(.segmented)
                    }
                    .padding(.horizontal, AppTheme.Spacing.lg)
                    .padding(.top, AppTheme.Spacing.lg)
                    
                    StatCard(
                        icon: "dollarsign.circle.fill",
                        title: "Total Expenses (\(selectedPeriod.rawValue))",
                        value: totalExpenses.asCurrency,
                        color: AppTheme.Colors.accent
                    )
                    .padding(.horizontal, AppTheme.Spacing.lg)
                    
                    if !filteredExpenses.isEmpty {
                        VStack(spacing: AppTheme.Spacing.md) {
                            Text("Category Breakdown")
                                .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            PieChartView(data: pieChartData)
                                .frame(height: 250)
                            
                            CategoryLegendView(data: categoryData, total: totalExpenses)
                        }
                        .padding(AppTheme.Spacing.lg)
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                        .padding(.horizontal, AppTheme.Spacing.lg)
                        
                        VStack(spacing: AppTheme.Spacing.md) {
                            HStack {
                                Text("Recent Expenses")
                                    .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                                
                                Spacer()
                                
                                Text("\(filteredExpenses.count) total")
                                    .font(.system(size: AppTheme.FontSize.body))
                                    .foregroundColor(AppTheme.Colors.textSecondary)
                            }
                            
                            ForEach(filteredExpenses.prefix(10)) { expense in
                                ExpenseRow(expense: expense)
                            }
                        }
                        .padding(AppTheme.Spacing.lg)
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                        .padding(.horizontal, AppTheme.Spacing.lg)
                    } else {
                        EmptyStateView(
                            icon: "chart.pie",
                            title: "No Expenses Yet",
                            message: "Start tracking your expenses to see insights and analytics",
                            actionTitle: "Add Your First Expense",
                            action: { showAddExpense = true }
                        )
                        .padding(.top, AppTheme.Spacing.xxl)
                    }
                    
                    Spacer(minLength: 80)
                }
            }
            
            VStack {
                Spacer()
                Button(action: { showAddExpense = true }) {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 20))
                        Text("Add Expense")
                            .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                    }
                }
                .accentButtonStyle()
                .padding(.horizontal, AppTheme.Spacing.lg)
                .padding(.bottom, AppTheme.Spacing.lg)
                .shadow(radius: 10)
            }
        }
        .sheet(isPresented: $showAddExpense) {
            AddExpenseView()
        }
    }
    
    var pieChartData: [PieSliceData] {
        categoryData.map { category, amount in
            PieSliceData(
                value: amount,
                color: Color(hex: category.colorHex),
                label: category.rawValue
            )
        }
    }
}

struct ExpenseRow: View {
    let expense: Expense
    @StateObject private var dataService = DataService.shared
    
    var body: some View {
        HStack(spacing: AppTheme.Spacing.md) {
            ZStack {
                Circle()
                    .fill(Color(hex: expense.category.colorHex).opacity(0.2))
                    .frame(width: 44, height: 44)
                
                Image(systemName: expense.category.icon)
                    .font(.system(size: 18))
                    .foregroundColor(Color(hex: expense.category.colorHex))
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(expense.note)
                    .font(.system(size: AppTheme.FontSize.medium, weight: .medium))
                    .foregroundColor(AppTheme.Colors.textPrimary)
                    .lineLimit(1)
                
                HStack {
                    Text(expense.category.rawValue)
                        .font(.system(size: AppTheme.FontSize.small))
                        .foregroundColor(AppTheme.Colors.textSecondary)
                    
                    Text("•")
                        .foregroundColor(AppTheme.Colors.textTertiary)
                    
                    Text(expense.date.formatted(as: "MMM d, yyyy"))
                        .font(.system(size: AppTheme.FontSize.small))
                        .foregroundColor(AppTheme.Colors.textSecondary)
                }
            }
            
            Spacer()
            
            Text(expense.amount.asCurrency)
                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                .foregroundColor(AppTheme.Colors.textPrimary)
        }
        .padding(AppTheme.Spacing.md)
        .background(AppTheme.Colors.background2.opacity(0.3))
        .cornerRadius(AppTheme.CornerRadius.sm)
        .contextMenu {
            Button(role: .destructive) {
                dataService.deleteExpense(expense)
            } label: {
                Label("Delete", systemImage: "trash")
            }
        }
    }
}

struct CategoryLegendView: View {
    let data: [ExpenseCategory: Double]
    let total: Double
    
    var sortedData: [(ExpenseCategory, Double)] {
        data.sorted { $0.value > $1.value }
    }
    
    var body: some View {
        VStack(spacing: AppTheme.Spacing.sm) {
            ForEach(sortedData, id: \.0) { category, amount in
                HStack(spacing: AppTheme.Spacing.sm) {
                    Circle()
                        .fill(Color(hex: category.colorHex))
                        .frame(width: 12, height: 12)
                    
                    Text(category.rawValue)
                        .font(.system(size: AppTheme.FontSize.body))
                        .foregroundColor(AppTheme.Colors.textPrimary)
                    
                    Spacer()
                    
                    Text(amount.asCurrency)
                        .font(.system(size: AppTheme.FontSize.body, weight: .medium))
                        .foregroundColor(AppTheme.Colors.textPrimary)
                    
                    Text(total > 0 ? "(\(Int((amount / total) * 100))%)" : "(0%)")
                        .font(.system(size: AppTheme.FontSize.small))
                        .foregroundColor(AppTheme.Colors.textSecondary)
                }
            }
        }
    }
}

enum TimePeriod: String, CaseIterable {
    case week = "Week"
    case month = "Month"
    case year = "Year"
}

#Preview {
    ExpensesView()
}
