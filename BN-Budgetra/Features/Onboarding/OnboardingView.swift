//
//  OnboardingView.swift
//  BN-Budgetra
//
//  Main onboarding flow coordinator
//

import SwiftUI

struct OnboardingView: View {
    @StateObject private var dataService = DataService.shared
    @State private var currentPage = 0
    @State private var monthlyIncome: Double = 0
    @State private var savingsGoal: Double = 0
    
    var body: some View {
        ZStack {
            AppTheme.Colors.background1.ignoresSafeArea()
            
            TabView(selection: $currentPage) {
                WelcomeScreen(currentPage: $currentPage)
                    .tag(0)
                
                PersonalizationScreen(
                    monthlyIncome: $monthlyIncome,
                    savingsGoal: $savingsGoal,
                    currentPage: $currentPage
                )
                .tag(1)
                
                OverviewTourScreen(
                    onComplete: completeOnboarding
                )
                .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .indexViewStyle(.page(backgroundDisplayMode: .never))
        }
    }
    
    private func completeOnboarding() {
        dataService.monthlyIncome = monthlyIncome
        dataService.savingsGoal = savingsGoal
        dataService.hasCompletedOnboarding = true
    }
}

// MARK: - Welcome Screen
struct WelcomeScreen: View {
    @Binding var currentPage: Int
    
    var body: some View {
        VStack(spacing: AppTheme.Spacing.xl) {
            Spacer()
            
            Image(systemName: "chart.line.uptrend.xyaxis.circle.fill")
                .font(.system(size: 100))
                .foregroundColor(AppTheme.Colors.accent)
            
            VStack(spacing: AppTheme.Spacing.md) {
                Text("BN: Budgetra")
                    .font(.system(size: AppTheme.FontSize.largeTitle, weight: .bold))
                    .foregroundColor(AppTheme.Colors.textPrimary)
                
                Text("Your Complete Finance Management Solution")
                    .font(.system(size: AppTheme.FontSize.large))
                    .foregroundColor(AppTheme.Colors.textSecondary)
                    .multilineTextAlignment(.center)
            }
            
            VStack(alignment: .leading, spacing: AppTheme.Spacing.lg) {
                FeatureRow(icon: "chart.pie.fill", title: "Track Expenses", description: "Categorize and analyze spending")
                FeatureRow(icon: "chart.line.uptrend.xyaxis", title: "Monitor Investments", description: "Real-time portfolio tracking")
                FeatureRow(icon: "target", title: "Budget Planning", description: "Set goals and track progress")
                FeatureRow(icon: "heart.circle.fill", title: "Health Score", description: "Measure financial wellness")
            }
            .padding(.horizontal, AppTheme.Spacing.xl)
            
            Spacer()
            
            Button("Get Started") {
                withAnimation {
                    currentPage = 1
                }
            }
            .accentButtonStyle()
            .padding(.horizontal, AppTheme.Spacing.xl)
            .padding(.bottom, AppTheme.Spacing.xl)
        }
    }
}

// MARK: - Personalization Screen
struct PersonalizationScreen: View {
    @Binding var monthlyIncome: Double
    @Binding var savingsGoal: Double
    @Binding var currentPage: Int
    
    @State private var incomeText = ""
    @State private var savingsText = ""
    
    var body: some View {
        ScrollView {
            VStack(spacing: AppTheme.Spacing.xl) {
                VStack(spacing: AppTheme.Spacing.md) {
                    Text("Personalize Your Experience")
                        .font(.system(size: AppTheme.FontSize.largeTitle, weight: .bold))
                        .foregroundColor(AppTheme.Colors.textPrimary)
                    
                    Text("Help us understand your financial goals")
                        .font(.system(size: AppTheme.FontSize.medium))
                        .foregroundColor(AppTheme.Colors.textSecondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, AppTheme.Spacing.xxl)
                
                VStack(spacing: AppTheme.Spacing.xl) {
                    VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                        Label("Monthly Income", systemImage: "dollarsign.circle.fill")
                            .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                        
                        HStack {
                            Text("$")
                                .foregroundColor(AppTheme.Colors.textSecondary)
                            TextField("5000", text: $incomeText)
                                .keyboardType(.decimalPad)
                                .foregroundColor(AppTheme.Colors.textPrimary)
                                .onChange(of: incomeText) { newValue in
                                    monthlyIncome = Double(newValue) ?? 0
                                }
                        }
                        .padding()
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                        
                        Text("Current: \(monthlyIncome.asCurrency)")
                            .font(.system(size: AppTheme.FontSize.small))
                            .foregroundColor(AppTheme.Colors.accent)
                    }
                    
                    VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                        Label("Monthly Savings Goal", systemImage: "target")
                            .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                        
                        HStack {
                            Text("$")
                                .foregroundColor(AppTheme.Colors.textSecondary)
                            TextField("1000", text: $savingsText)
                                .keyboardType(.decimalPad)
                                .foregroundColor(AppTheme.Colors.textPrimary)
                                .onChange(of: savingsText) { newValue in
                                    savingsGoal = Double(newValue) ?? 0
                                }
                        }
                        .padding()
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                        
                        Text("Goal: \(savingsGoal.asCurrency)")
                            .font(.system(size: AppTheme.FontSize.small))
                            .foregroundColor(AppTheme.Colors.accent)
                    }
                }
                .padding(.horizontal, AppTheme.Spacing.xl)
                
                Spacer()
                
                VStack(spacing: AppTheme.Spacing.md) {
                    Button("Continue") {
                        withAnimation {
                            currentPage = 2
                        }
                    }
                    .accentButtonStyle()
                    
                    Button("Skip") {
                        withAnimation {
                            currentPage = 2
                        }
                    }
                    .secondaryButtonStyle()
                }
                .padding(.horizontal, AppTheme.Spacing.xl)
                .padding(.bottom, AppTheme.Spacing.xl)
            }
        }
    }
}

// MARK: - Overview Tour Screen
struct OverviewTourScreen: View {
    var onComplete: () -> Void
    
    var body: some View {
        ScrollView {
            VStack(spacing: AppTheme.Spacing.xl) {
                Spacer(minLength: AppTheme.Spacing.xxl)
                
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(AppTheme.Colors.accent)
                
                VStack(spacing: AppTheme.Spacing.md) {
                    Text("You're All Set!")
                        .font(.system(size: AppTheme.FontSize.largeTitle, weight: .bold))
                        .foregroundColor(AppTheme.Colors.textPrimary)
                    
                    Text("Here's what you can do with BN: Budgetra")
                        .font(.system(size: AppTheme.FontSize.medium))
                        .foregroundColor(AppTheme.Colors.textSecondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal, AppTheme.Spacing.xl)
                
                VStack(alignment: .leading, spacing: AppTheme.Spacing.lg) {
                    TourFeatureCard(
                        icon: "chart.pie.fill",
                        color: AppTheme.Colors.primary,
                        title: "Expense Insights",
                        description: "Track and categorize your expenses with visual analytics"
                    )
                    
                    TourFeatureCard(
                        icon: "chart.line.uptrend.xyaxis",
                        color: AppTheme.Colors.accent,
                        title: "Investment Tracker",
                        description: "Monitor your portfolio performance in real-time"
                    )
                    
                    TourFeatureCard(
                        icon: "target",
                        color: AppTheme.Colors.primary,
                        title: "Budget Planner",
                        description: "Set budgets and track your progress toward goals"
                    )
                    
                    TourFeatureCard(
                        icon: "heart.circle.fill",
                        color: AppTheme.Colors.accent,
                        title: "Health Score",
                        description: "Get insights into your overall financial wellness"
                    )
                }
                .padding(.horizontal, AppTheme.Spacing.xl)
                
                Button("Start Managing Finances") {
                    onComplete()
                }
                .accentButtonStyle()
                .padding(.horizontal, AppTheme.Spacing.xl)
                .padding(.top, AppTheme.Spacing.xl)
                .padding(.bottom, AppTheme.Spacing.xxl)
            }
        }
    }
}

// MARK: - Helper Views
struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: AppTheme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(AppTheme.Colors.accent)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                    .foregroundColor(AppTheme.Colors.textPrimary)
                
                Text(description)
                    .font(.system(size: AppTheme.FontSize.small))
                    .foregroundColor(AppTheme.Colors.textSecondary)
            }
            
            Spacer()
        }
    }
}

struct TourFeatureCard: View {
    let icon: String
    let color: Color
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: AppTheme.Spacing.md) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.2))
                    .frame(width: 50, height: 50)
                
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(color)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                    .foregroundColor(AppTheme.Colors.textPrimary)
                
                Text(description)
                    .font(.system(size: AppTheme.FontSize.small))
                    .foregroundColor(AppTheme.Colors.textSecondary)
                    .lineLimit(2)
            }
            
            Spacer()
        }
        .padding(AppTheme.Spacing.md)
        .background(AppTheme.Colors.background2.opacity(0.3))
        .cornerRadius(AppTheme.CornerRadius.md)
    }
}

#Preview {
    OnboardingView()
}
