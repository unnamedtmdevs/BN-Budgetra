//
//  InvestmentsView.swift
//  BN-Budgetra
//
//  Investment tracking view
//

import SwiftUI

struct InvestmentsView: View {
    @StateObject private var dataService = DataService.shared
    @State private var showAddInvestment = false
    
    var totalInvested: Double {
        dataService.investments.reduce(0) { $0 + $1.initialAmount }
    }
    
    var totalCurrentValue: Double {
        dataService.investments.reduce(0) { $0 + $1.currentValue }
    }
    
    var totalReturn: Double {
        totalCurrentValue - totalInvested
    }
    
    var returnPercentage: Double {
        guard totalInvested > 0 else { return 0 }
        return (totalReturn / totalInvested) * 100
    }
    
    var body: some View {
        ZStack {
            AppTheme.Colors.background1.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: AppTheme.Spacing.lg) {
                    Text("Investment Tracker")
                        .font(.system(size: AppTheme.FontSize.largeTitle, weight: .bold))
                        .foregroundColor(AppTheme.Colors.textPrimary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, AppTheme.Spacing.lg)
                        .padding(.top, AppTheme.Spacing.lg)
                    
                    if !dataService.investments.isEmpty {
                        VStack(spacing: AppTheme.Spacing.md) {
                            HStack(spacing: AppTheme.Spacing.md) {
                                StatCard(
                                    icon: "dollarsign.circle.fill",
                                    title: "Total Invested",
                                    value: totalInvested.asCurrency,
                                    color: AppTheme.Colors.primary
                                )
                                
                                StatCard(
                                    icon: "chart.line.uptrend.xyaxis",
                                    title: "Current Value",
                                    value: totalCurrentValue.asCurrency,
                                    color: AppTheme.Colors.accent
                                )
                            }
                            
                            StatCard(
                                icon: totalReturn >= 0 ? "arrow.up.circle.fill" : "arrow.down.circle.fill",
                                title: "Total Return",
                                value: totalReturn.asCurrency,
                                subtitle: "\(returnPercentage >= 0 ? "+" : "")\(String(format: "%.2f", returnPercentage))%",
                                color: totalReturn >= 0 ? AppTheme.Colors.success : AppTheme.Colors.error
                            )
                        }
                        .padding(.horizontal, AppTheme.Spacing.lg)
                        
                        VStack(spacing: AppTheme.Spacing.md) {
                            HStack {
                                Text("Portfolio")
                                    .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                                
                                Spacer()
                                
                                Text("\(dataService.investments.count) investments")
                                    .font(.system(size: AppTheme.FontSize.body))
                                    .foregroundColor(AppTheme.Colors.textSecondary)
                            }
                            
                            ForEach(dataService.investments) { investment in
                                InvestmentRow(investment: investment)
                            }
                        }
                        .padding(AppTheme.Spacing.lg)
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                        .padding(.horizontal, AppTheme.Spacing.lg)
                    } else {
                        EmptyStateView(
                            icon: "chart.line.uptrend.xyaxis",
                            title: "No Investments Yet",
                            message: "Start tracking your investments to monitor your portfolio performance",
                            actionTitle: "Add Your First Investment",
                            action: { showAddInvestment = true }
                        )
                        .padding(.top, AppTheme.Spacing.xxl)
                    }
                    
                    Spacer(minLength: 80)
                }
            }
            
            VStack {
                Spacer()
                Button(action: { showAddInvestment = true }) {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 20))
                        Text("Add Investment")
                            .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                    }
                }
                .accentButtonStyle()
                .padding(.horizontal, AppTheme.Spacing.lg)
                .padding(.bottom, AppTheme.Spacing.lg)
                .shadow(radius: 10)
            }
        }
        .sheet(isPresented: $showAddInvestment) {
            AddInvestmentView()
        }
    }
}

struct InvestmentRow: View {
    let investment: Investment
    @StateObject private var dataService = DataService.shared
    @State private var showEditSheet = false
    
    var body: some View {
        Button(action: { showEditSheet = true }) {
            VStack(spacing: AppTheme.Spacing.sm) {
                HStack {
                    ZStack {
                        Circle()
                            .fill(AppTheme.Colors.primary.opacity(0.2))
                            .frame(width: 44, height: 44)
                        
                        Image(systemName: investment.type.icon)
                            .font(.system(size: 18))
                            .foregroundColor(AppTheme.Colors.primary)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(investment.name)
                            .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                            .lineLimit(1)
                        
                        Text(investment.type.rawValue)
                            .font(.system(size: AppTheme.FontSize.small))
                            .foregroundColor(AppTheme.Colors.textSecondary)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        Text(investment.currentValue.asCurrency)
                            .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                        
                        HStack(spacing: 4) {
                            Image(systemName: investment.isProfit ? "arrow.up" : "arrow.down")
                                .font(.system(size: 10))
                            
                            Text("\(investment.isProfit ? "+" : "")\(String(format: "%.1f", investment.returnPercentage))%")
                                .font(.system(size: AppTheme.FontSize.small, weight: .medium))
                        }
                        .foregroundColor(investment.isProfit ? AppTheme.Colors.success : AppTheme.Colors.error)
                    }
                }
                
                Divider()
                    .background(AppTheme.Colors.textTertiary)
                
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Initial Investment")
                            .font(.system(size: AppTheme.FontSize.small))
                            .foregroundColor(AppTheme.Colors.textSecondary)
                        
                        Text(investment.initialAmount.asCurrency)
                            .font(.system(size: AppTheme.FontSize.body, weight: .medium))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        Text("Return")
                            .font(.system(size: AppTheme.FontSize.small))
                            .foregroundColor(AppTheme.Colors.textSecondary)
                        
                        Text(investment.returnAmount.asCurrency)
                            .font(.system(size: AppTheme.FontSize.body, weight: .medium))
                            .foregroundColor(investment.isProfit ? AppTheme.Colors.success : AppTheme.Colors.error)
                    }
                }
            }
            .padding(AppTheme.Spacing.md)
            .background(AppTheme.Colors.background2.opacity(0.3))
            .cornerRadius(AppTheme.CornerRadius.md)
        }
        .buttonStyle(.plain)
        .contextMenu {
            Button(role: .destructive) {
                dataService.deleteInvestment(investment)
            } label: {
                Label("Delete", systemImage: "trash")
            }
        }
        .sheet(isPresented: $showEditSheet) {
            EditInvestmentView(investment: investment)
        }
    }
}

#Preview {
    InvestmentsView()
}
