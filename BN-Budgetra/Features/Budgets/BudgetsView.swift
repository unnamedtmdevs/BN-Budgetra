//
//  BudgetsView.swift
//  BN-Budgetra
//
//  Budget planning view
//

import SwiftUI

struct BudgetsView: View {
    @StateObject private var dataService = DataService.shared
    @State private var showAddBudget = false
    
    var activeBudgets: [Budget] {
        dataService.budgets.filter { $0.endDate >= Date() }
    }
    
    var totalBudgetLimit: Double {
        activeBudgets.reduce(0) { $0 + $1.limit }
    }
    
    var totalSpent: Double {
        activeBudgets.reduce(0) { total, budget in
            total + dataService.getBudgetSpent(for: budget)
        }
    }
    
    var overallProgress: Double {
        guard totalBudgetLimit > 0 else { return 0 }
        return min((totalSpent / totalBudgetLimit) * 100, 100)
    }
    
    var body: some View {
        ZStack {
            AppTheme.Colors.background1.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: AppTheme.Spacing.lg) {
                    Text("Budget Planner")
                        .font(.system(size: AppTheme.FontSize.largeTitle, weight: .bold))
                        .foregroundColor(AppTheme.Colors.textPrimary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, AppTheme.Spacing.lg)
                        .padding(.top, AppTheme.Spacing.lg)
                    
                    if !activeBudgets.isEmpty {
                        VStack(spacing: AppTheme.Spacing.md) {
                            HStack(spacing: AppTheme.Spacing.md) {
                                StatCard(
                                    icon: "target",
                                    title: "Total Budget",
                                    value: totalBudgetLimit.asCurrency,
                                    color: AppTheme.Colors.primary
                                )
                                
                                StatCard(
                                    icon: "creditcard.fill",
                                    title: "Total Spent",
                                    value: totalSpent.asCurrency,
                                    subtitle: "\(Int(overallProgress))% used",
                                    color: overallProgress > 80 ? AppTheme.Colors.warning : AppTheme.Colors.accent
                                )
                            }
                            
                            VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                                HStack {
                                    Text("Overall Progress")
                                        .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                        .foregroundColor(AppTheme.Colors.textPrimary)
                                    
                                    Spacer()
                                    
                                    Text("\(Int(overallProgress))%")
                                        .font(.system(size: AppTheme.FontSize.medium, weight: .bold))
                                        .foregroundColor(
                                            overallProgress >= 100 ? AppTheme.Colors.error :
                                            overallProgress >= 80 ? AppTheme.Colors.warning :
                                            AppTheme.Colors.accent
                                        )
                                }
                                
                                ProgressBar(
                                    progress: overallProgress,
                                    color: overallProgress >= 100 ? AppTheme.Colors.error :
                                           overallProgress >= 80 ? AppTheme.Colors.warning :
                                           AppTheme.Colors.accent
                                )
                            }
                            .padding(AppTheme.Spacing.lg)
                            .background(AppTheme.Colors.background2.opacity(0.5))
                            .cornerRadius(AppTheme.CornerRadius.md)
                        }
                        .padding(.horizontal, AppTheme.Spacing.lg)
                        
                        VStack(spacing: AppTheme.Spacing.md) {
                            HStack {
                                Text("Active Budgets")
                                    .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                                
                                Spacer()
                                
                                Text("\(activeBudgets.count) budgets")
                                    .font(.system(size: AppTheme.FontSize.body))
                                    .foregroundColor(AppTheme.Colors.textSecondary)
                            }
                            
                            ForEach(activeBudgets) { budget in
                                BudgetCard(budget: budget)
                            }
                        }
                        .padding(AppTheme.Spacing.lg)
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                        .padding(.horizontal, AppTheme.Spacing.lg)
                    } else {
                        EmptyStateView(
                            icon: "target",
                            title: "No Budgets Set",
                            message: "Create budgets to track your spending and reach your financial goals",
                            actionTitle: "Create Your First Budget",
                            action: { showAddBudget = true }
                        )
                        .padding(.top, AppTheme.Spacing.xxl)
                    }
                    
                    Spacer(minLength: 80)
                }
            }
            
            VStack {
                Spacer()
                Button(action: { showAddBudget = true }) {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 20))
                        Text("Create Budget")
                            .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                    }
                }
                .accentButtonStyle()
                .padding(.horizontal, AppTheme.Spacing.lg)
                .padding(.bottom, AppTheme.Spacing.lg)
                .shadow(radius: 10)
            }
        }
        .sheet(isPresented: $showAddBudget) {
            AddBudgetView()
        }
    }
}

struct BudgetCard: View {
    let budget: Budget
    @StateObject private var dataService = DataService.shared
    
    var spent: Double {
        dataService.getBudgetSpent(for: budget)
    }
    
    var progress: Double {
        guard budget.limit > 0 else { return 0 }
        return min((spent / budget.limit) * 100, 100)
    }
    
    var remaining: Double {
        max(budget.limit - spent, 0)
    }
    
    var progressColor: Color {
        if progress >= 100 {
            return AppTheme.Colors.error
        } else if progress >= budget.alertThreshold {
            return AppTheme.Colors.warning
        } else {
            return AppTheme.Colors.accent
        }
    }
    
    var daysRemaining: Int {
        let calendar = Calendar.current
        let days = calendar.dateComponents([.day], from: Date(), to: budget.endDate).day ?? 0
        return max(days, 0)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            HStack {
                ZStack {
                    Circle()
                        .fill(Color(hex: budget.category.colorHex).opacity(0.2))
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: budget.category.icon)
                        .font(.system(size: 18))
                        .foregroundColor(Color(hex: budget.category.colorHex))
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(budget.category.rawValue)
                        .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                        .foregroundColor(AppTheme.Colors.textPrimary)
                    
                    Text(budget.period.rawValue)
                        .font(.system(size: AppTheme.FontSize.small))
                        .foregroundColor(AppTheme.Colors.textSecondary)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text(spent.asCurrency)
                        .font(.system(size: AppTheme.FontSize.medium, weight: .bold))
                        .foregroundColor(progressColor)
                    
                    Text("of \(budget.limit.asCurrency)")
                        .font(.system(size: AppTheme.FontSize.small))
                        .foregroundColor(AppTheme.Colors.textSecondary)
                }
            }
            
            VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                HStack {
                    Text("\(Int(progress))% used")
                        .font(.system(size: AppTheme.FontSize.small, weight: .medium))
                        .foregroundColor(progressColor)
                    
                    Spacer()
                    
                    Text("\(remaining.asCurrency) remaining")
                        .font(.system(size: AppTheme.FontSize.small))
                        .foregroundColor(AppTheme.Colors.textSecondary)
                }
                
                ProgressBar(progress: progress, color: progressColor)
            }
            
            HStack {
                Image(systemName: "calendar")
                    .font(.system(size: 12))
                    .foregroundColor(AppTheme.Colors.textSecondary)
                
                Text("\(daysRemaining) days remaining")
                    .font(.system(size: AppTheme.FontSize.small))
                    .foregroundColor(AppTheme.Colors.textSecondary)
                
                Spacer()
                
                if progress >= budget.alertThreshold {
                    HStack(spacing: 4) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.system(size: 10))
                        Text("Alert")
                            .font(.system(size: AppTheme.FontSize.small, weight: .medium))
                    }
                    .foregroundColor(AppTheme.Colors.warning)
                }
            }
        }
        .padding(AppTheme.Spacing.md)
        .background(AppTheme.Colors.background2.opacity(0.3))
        .cornerRadius(AppTheme.CornerRadius.md)
        .contextMenu {
            Button(role: .destructive) {
                dataService.deleteBudget(budget)
            } label: {
                Label("Delete", systemImage: "trash")
            }
        }
    }
}

#Preview {
    BudgetsView()
}
