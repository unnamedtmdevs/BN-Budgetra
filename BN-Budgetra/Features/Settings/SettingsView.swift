//
//  SettingsView.swift
//  BN-Budgetra
//
//  Settings and account management
//

import SwiftUI

struct SettingsView: View {
    @StateObject private var dataService = DataService.shared
    @State private var showDeleteConfirmation = false
    @State private var showPrivacyPolicy = false
    @State private var showSupport = false
    @State private var showAbout = false
    
    var body: some View {
        ZStack {
            AppTheme.Colors.background1.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: AppTheme.Spacing.lg) {
                    Text("Settings")
                        .font(.system(size: AppTheme.FontSize.largeTitle, weight: .bold))
                        .foregroundColor(AppTheme.Colors.textPrimary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, AppTheme.Spacing.lg)
                        .padding(.top, AppTheme.Spacing.lg)
                    
                    VStack(spacing: AppTheme.Spacing.md) {
                        Text("Preferences")
                            .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        VStack(spacing: 0) {
                            SettingsRow(
                                icon: "dollarsign.circle.fill",
                                title: "Monthly Income",
                                value: dataService.monthlyIncome.asCurrency,
                                color: AppTheme.Colors.primary
                            )
                            
                            Divider()
                                .background(AppTheme.Colors.textTertiary)
                                .padding(.leading, 56)
                            
                            SettingsRow(
                                icon: "target",
                                title: "Savings Goal",
                                value: dataService.savingsGoal.asCurrency,
                                color: AppTheme.Colors.accent
                            )
                        }
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                    }
                    .padding(.horizontal, AppTheme.Spacing.lg)
                    
                    VStack(spacing: AppTheme.Spacing.md) {
                        Text("Data")
                            .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        VStack(spacing: 0) {
                            SettingsButtonRow(
                                icon: "chart.bar.fill",
                                title: "Total Expenses",
                                value: "\(dataService.expenses.count)",
                                color: AppTheme.Colors.accent
                            )
                            
                            Divider()
                                .background(AppTheme.Colors.textTertiary)
                                .padding(.leading, 56)
                            
                            SettingsButtonRow(
                                icon: "chart.line.uptrend.xyaxis",
                                title: "Total Investments",
                                value: "\(dataService.investments.count)",
                                color: AppTheme.Colors.primary
                            )
                            
                            Divider()
                                .background(AppTheme.Colors.textTertiary)
                                .padding(.leading, 56)
                            
                            SettingsButtonRow(
                                icon: "target",
                                title: "Total Budgets",
                                value: "\(dataService.budgets.count)",
                                color: AppTheme.Colors.accent
                            )
                        }
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                    }
                    .padding(.horizontal, AppTheme.Spacing.lg)
                    
                    VStack(spacing: AppTheme.Spacing.md) {
                        Text("Support & Information")
                            .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        VStack(spacing: 0) {
                            SettingsActionRow(
                                icon: "shield.fill",
                                title: "Privacy Policy",
                                color: AppTheme.Colors.primary
                            ) {
                                showPrivacyPolicy = true
                            }
                            
                            Divider()
                                .background(AppTheme.Colors.textTertiary)
                                .padding(.leading, 56)
                            
                            SettingsActionRow(
                                icon: "questionmark.circle.fill",
                                title: "Support",
                                color: AppTheme.Colors.accent
                            ) {
                                showSupport = true
                            }
                            
                            Divider()
                                .background(AppTheme.Colors.textTertiary)
                                .padding(.leading, 56)
                            
                            SettingsActionRow(
                                icon: "info.circle.fill",
                                title: "About",
                                color: AppTheme.Colors.primary
                            ) {
                                showAbout = true
                            }
                        }
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                    }
                    .padding(.horizontal, AppTheme.Spacing.lg)
                    
                    VStack(spacing: AppTheme.Spacing.md) {
                        Button(action: { showDeleteConfirmation = true }) {
                            HStack {
                                Image(systemName: "trash.fill")
                                    .font(.system(size: 16))
                                Text("Delete Account & All Data")
                                    .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                            }
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(AppTheme.Colors.error)
                            .cornerRadius(AppTheme.CornerRadius.md)
                        }
                        
                        Text("This will permanently delete all your data and reset the app to initial state. This action cannot be undone.")
                            .font(.system(size: AppTheme.FontSize.small))
                            .foregroundColor(AppTheme.Colors.textSecondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.horizontal, AppTheme.Spacing.lg)
                    .padding(.top, AppTheme.Spacing.xl)
                    
                    Text("BN: Budgetra v1.0.0")
                        .font(.system(size: AppTheme.FontSize.small))
                        .foregroundColor(AppTheme.Colors.textTertiary)
                        .padding(.top, AppTheme.Spacing.lg)
                    
                    Spacer(minLength: AppTheme.Spacing.xl)
                }
            }
        }
        .alert("Delete Account", isPresented: $showDeleteConfirmation) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                deleteAccount()
            }
        } message: {
            Text("Are you sure you want to delete your account and all data? This action cannot be undone.")
        }
        .sheet(isPresented: $showPrivacyPolicy) {
            PrivacyPolicyView()
        }
        .sheet(isPresented: $showSupport) {
            SupportView()
        }
        .sheet(isPresented: $showAbout) {
            AboutView()
        }
    }
    
    private func deleteAccount() {
        dataService.resetAllData()
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: AppTheme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
                .frame(width: 32)
            
            Text(title)
                .font(.system(size: AppTheme.FontSize.medium))
                .foregroundColor(AppTheme.Colors.textPrimary)
            
            Spacer()
            
            Text(value)
                .font(.system(size: AppTheme.FontSize.medium, weight: .medium))
                .foregroundColor(AppTheme.Colors.textSecondary)
        }
        .padding(AppTheme.Spacing.lg)
    }
}

struct SettingsButtonRow: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: AppTheme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
                .frame(width: 32)
            
            Text(title)
                .font(.system(size: AppTheme.FontSize.medium))
                .foregroundColor(AppTheme.Colors.textPrimary)
            
            Spacer()
            
            Text(value)
                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                .foregroundColor(color)
        }
        .padding(AppTheme.Spacing.lg)
    }
}

struct SettingsActionRow: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: AppTheme.Spacing.md) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(color)
                    .frame(width: 32)
                
                Text(title)
                    .font(.system(size: AppTheme.FontSize.medium))
                    .foregroundColor(AppTheme.Colors.textPrimary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(AppTheme.Colors.textTertiary)
            }
            .padding(AppTheme.Spacing.lg)
        }
    }
}

struct PrivacyPolicyView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.Colors.background1.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: AppTheme.Spacing.lg) {
                        Text("Privacy Policy")
                            .font(.system(size: AppTheme.FontSize.largeTitle, weight: .bold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                        
                        Text("Last updated: \(Date().formatted(as: "MMMM d, yyyy"))")
                            .font(.system(size: AppTheme.FontSize.small))
                            .foregroundColor(AppTheme.Colors.textSecondary)
                        
                        SectionView(
                            title: "Data Collection",
                            content: "BN: Budgetra stores all your financial data locally on your device. We do not collect, transmit, or share any of your personal or financial information with third parties."
                        )
                        
                        SectionView(
                            title: "Data Storage",
                            content: "All expenses, investments, budgets, and personal preferences are stored securely on your device using iOS secure storage mechanisms. Your data never leaves your device."
                        )
                        
                        SectionView(
                            title: "Security",
                            content: "We provide optional biometric authentication (Face ID/Touch ID) to protect your financial data. This feature uses Apple's secure authentication system and we do not have access to your biometric data."
                        )
                        
                        SectionView(
                            title: "Data Deletion",
                            content: "You can delete all your data at any time through the Settings page. This action will permanently remove all information from your device and cannot be undone."
                        )
                        
                        SectionView(
                            title: "Contact",
                            content: "If you have any questions about this Privacy Policy, please contact us through the Support section in Settings."
                        )
                    }
                    .padding(AppTheme.Spacing.lg)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(AppTheme.Colors.accent)
                }
            }
        }
    }
}

struct SupportView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.Colors.background1.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: AppTheme.Spacing.xl) {
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                            Text("Support")
                                .font(.system(size: AppTheme.FontSize.largeTitle, weight: .bold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            Text("We're here to help you manage your finances")
                                .font(.system(size: AppTheme.FontSize.body))
                                .foregroundColor(AppTheme.Colors.textSecondary)
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.lg) {
                            SupportCard(
                                icon: "chart.pie.fill",
                                title: "Track Expenses",
                                description: "Categorize your spending and view detailed analytics with interactive pie charts."
                            )
                            
                            SupportCard(
                                icon: "chart.line.uptrend.xyaxis",
                                title: "Monitor Investments",
                                description: "Keep track of your investment portfolio and monitor returns in real-time."
                            )
                            
                            SupportCard(
                                icon: "target",
                                title: "Set Budgets",
                                description: "Create category budgets with custom alerts to stay on track with your spending goals."
                            )
                            
                            SupportCard(
                                icon: "heart.circle.fill",
                                title: "Health Score",
                                description: "View your Financial Health Score based on spending habits, savings, and investments."
                            )
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                            Text("Need More Help?")
                                .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            Text("For additional support or feature requests, please visit our website or contact our support team.")
                                .font(.system(size: AppTheme.FontSize.body))
                                .foregroundColor(AppTheme.Colors.textSecondary)
                        }
                        .padding(AppTheme.Spacing.lg)
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                    }
                    .padding(AppTheme.Spacing.lg)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(AppTheme.Colors.accent)
                }
            }
        }
    }
}

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.Colors.background1.ignoresSafeArea()
                
                VStack(spacing: AppTheme.Spacing.xl) {
                    Spacer()
                    
                    Image(systemName: "chart.line.uptrend.xyaxis.circle.fill")
                        .font(.system(size: 100))
                        .foregroundColor(AppTheme.Colors.accent)
                    
                    VStack(spacing: AppTheme.Spacing.md) {
                        Text("BN: Budgetra")
                            .font(.system(size: AppTheme.FontSize.largeTitle, weight: .bold))
                            .foregroundColor(AppTheme.Colors.textPrimary)
                        
                        Text("Version 1.0.0")
                            .font(.system(size: AppTheme.FontSize.body))
                            .foregroundColor(AppTheme.Colors.textSecondary)
                    }
                    
                    Text("Your Complete Finance Management Solution")
                        .font(.system(size: AppTheme.FontSize.medium))
                        .foregroundColor(AppTheme.Colors.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, AppTheme.Spacing.xl)
                    
                    VStack(spacing: AppTheme.Spacing.lg) {
                        AboutFeature(icon: "lock.shield.fill", text: "Privacy-focused - Your data stays on your device")
                        AboutFeature(icon: "chart.bar.fill", text: "Comprehensive financial tracking and analytics")
                        AboutFeature(icon: "bolt.fill", text: "Real-time insights into your financial health")
                    }
                    .padding(.horizontal, AppTheme.Spacing.xl)
                    
                    Spacer()
                    
                    Text("© 2026 BN: Budgetra. All rights reserved.")
                        .font(.system(size: AppTheme.FontSize.small))
                        .foregroundColor(AppTheme.Colors.textTertiary)
                        .padding(.bottom, AppTheme.Spacing.xl)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(AppTheme.Colors.accent)
                }
            }
        }
    }
}

struct SectionView: View {
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            Text(title)
                .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                .foregroundColor(AppTheme.Colors.textPrimary)
            
            Text(content)
                .font(.system(size: AppTheme.FontSize.body))
                .foregroundColor(AppTheme.Colors.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

struct SupportCard: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.md) {
            ZStack {
                Circle()
                    .fill(AppTheme.Colors.primary.opacity(0.2))
                    .frame(width: 44, height: 44)
                
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(AppTheme.Colors.primary)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                    .foregroundColor(AppTheme.Colors.textPrimary)
                
                Text(description)
                    .font(.system(size: AppTheme.FontSize.body))
                    .foregroundColor(AppTheme.Colors.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(AppTheme.Spacing.md)
        .background(AppTheme.Colors.background2.opacity(0.5))
        .cornerRadius(AppTheme.CornerRadius.md)
    }
}

struct AboutFeature: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: AppTheme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundColor(AppTheme.Colors.accent)
                .frame(width: 24)
            
            Text(text)
                .font(.system(size: AppTheme.FontSize.body))
                .foregroundColor(AppTheme.Colors.textSecondary)
                .multilineTextAlignment(.leading)
            
            Spacer()
        }
    }
}

#Preview {
    SettingsView()
}
