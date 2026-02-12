//
//  DashboardView.swift
//  BN-Budgetra
//
//  Main dashboard with Financial Health Score
//

import SwiftUI

struct DashboardView: View {
    @StateObject private var dataService = DataService.shared
    private let healthService = FinancialHealthService.shared
    
    var healthScore: Int {
        healthService.calculateHealthScore()
    }
    
    var healthCategory: (title: String, description: String, color: String) {
        healthService.getHealthCategory(for: healthScore)
    }
    
    var recommendations: [String] {
        healthService.getRecommendations()
    }
    
    var currentMonthExpenses: Double {
        dataService.getTotalExpenses(from: Date().startOfMonth, to: Date())
    }
    
    var totalInvestmentValue: Double {
        dataService.getTotalInvestmentValue()
    }
    
    var activeBudgets: Int {
        dataService.budgets.filter { $0.endDate >= Date() }.count
    }
    
    var body: some View {
        ZStack {
            AppTheme.Colors.background1.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: AppTheme.Spacing.lg) {
                    VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                        Text("Financial Dashboard")
                            .font(.system(size: AppTheme.FontSize.largeTitle, weight: .bold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                        
                        Text("Your complete financial overview")
                            .font(.system(size: AppTheme.FontSize.body))
                            .foregroundColor(AppTheme.Colors.textSecondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, AppTheme.Spacing.lg)
                    .padding(.top, AppTheme.Spacing.lg)
                    
                    VStack(spacing: AppTheme.Spacing.lg) {
                        VStack(spacing: AppTheme.Spacing.md) {
                            HStack {
                                Text("Financial Health Score")
                                    .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                                
                                Spacer()
                                
                                Image(systemName: "info.circle")
                                    .font(.system(size: 16))
                                    .foregroundColor(AppTheme.Colors.textSecondary)
                            }
                            
                            ZStack {
                                Circle()
                                    .stroke(AppTheme.Colors.background2, lineWidth: 20)
                                    .frame(width: 180, height: 180)
                                
                                Circle()
                                    .trim(from: 0, to: CGFloat(healthScore) / 100)
                                    .stroke(
                                        Color(hex: healthCategory.color),
                                        style: StrokeStyle(lineWidth: 20, lineCap: .round)
                                    )
                                    .frame(width: 180, height: 180)
                                    .rotationEffect(.degrees(-90))
                                
                                VStack(spacing: 4) {
                                    Text("\(healthScore)")
                                        .font(.system(size: 56, weight: .bold))
                                        .foregroundColor(AppTheme.Colors.textPrimary)
                                    
                                    Text("out of 100")
                                        .font(.system(size: AppTheme.FontSize.small))
                                        .foregroundColor(AppTheme.Colors.textSecondary)
                                }
                            }
                            .padding(.vertical, AppTheme.Spacing.lg)
                            
                            VStack(spacing: 4) {
                                Text(healthCategory.title)
                                    .font(.system(size: AppTheme.FontSize.large, weight: .bold))
                                    .foregroundColor(Color(hex: healthCategory.color))
                                
                                Text(healthCategory.description)
                                    .font(.system(size: AppTheme.FontSize.body))
                                    .foregroundColor(AppTheme.Colors.textSecondary)
                            }
                        }
                        .padding(AppTheme.Spacing.lg)
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                    }
                    .padding(.horizontal, AppTheme.Spacing.lg)
                    
                    VStack(spacing: AppTheme.Spacing.md) {
                        Text("Quick Stats")
                            .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        HStack(spacing: AppTheme.Spacing.md) {
                            QuickStatCard(
                                icon: "chart.pie.fill",
                                title: "This Month",
                                value: currentMonthExpenses.asCurrency,
                                color: AppTheme.Colors.accent
                            )
                            
                            QuickStatCard(
                                icon: "chart.line.uptrend.xyaxis",
                                title: "Investments",
                                value: totalInvestmentValue.asCompactCurrency,
                                color: AppTheme.Colors.primary
                            )
                        }
                        
                        HStack(spacing: AppTheme.Spacing.md) {
                            QuickStatCard(
                                icon: "target",
                                title: "Active Budgets",
                                value: "\(activeBudgets)",
                                color: AppTheme.Colors.primary
                            )
                            
                            QuickStatCard(
                                icon: "calendar",
                                title: "This Year",
                                value: dataService.getTotalExpenses(from: Date().startOfYear, to: Date()).asCompactCurrency,
                                color: AppTheme.Colors.accent
                            )
                        }
                    }
                    .padding(.horizontal, AppTheme.Spacing.lg)
                    
                    if !recommendations.isEmpty {
                        VStack(spacing: AppTheme.Spacing.md) {
                            HStack {
                                Image(systemName: "lightbulb.fill")
                                    .foregroundColor(AppTheme.Colors.accent)
                                
                                Text("Recommendations")
                                    .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                                
                                Spacer()
                            }
                            
                            ForEach(Array(recommendations.enumerated()), id: \.offset) { index, recommendation in
                                HStack(alignment: .top, spacing: AppTheme.Spacing.md) {
                                    Text("\(index + 1).")
                                        .font(.system(size: AppTheme.FontSize.body, weight: .semibold))
                                        .foregroundColor(AppTheme.Colors.accent)
                                        .frame(width: 24)
                                    
                                    Text(recommendation)
                                        .font(.system(size: AppTheme.FontSize.body))
                                        .foregroundColor(AppTheme.Colors.textPrimary)
                                    
                                    Spacer()
                                }
                                .padding(AppTheme.Spacing.md)
                                .background(AppTheme.Colors.background2.opacity(0.3))
                                .cornerRadius(AppTheme.CornerRadius.sm)
                            }
                        }
                        .padding(AppTheme.Spacing.lg)
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                        .padding(.horizontal, AppTheme.Spacing.lg)
                    }
                    
                    Spacer(minLength: AppTheme.Spacing.xl)
                }
            }
        }
    }
}

struct QuickStatCard: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
            
            Text(title)
                .font(.system(size: AppTheme.FontSize.small))
                .foregroundColor(AppTheme.Colors.textSecondary)
                .lineLimit(1)
            
            Text(value)
                .font(.system(size: AppTheme.FontSize.large, weight: .bold))
                .foregroundColor(AppTheme.Colors.textPrimary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .padding(AppTheme.Spacing.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.Colors.background2.opacity(0.5))
        .cornerRadius(AppTheme.CornerRadius.md)
    }
}

#Preview {
    DashboardView()
}
