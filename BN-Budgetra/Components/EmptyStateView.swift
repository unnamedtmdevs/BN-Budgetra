//
//  EmptyStateView.swift
//  BN-Budgetra
//
//  Empty state component
//

import SwiftUI

struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String
    let actionTitle: String?
    let action: (() -> Void)?
    
    init(icon: String, title: String, message: String, actionTitle: String? = nil, action: (() -> Void)? = nil) {
        self.icon = icon
        self.title = title
        self.message = message
        self.actionTitle = actionTitle
        self.action = action
    }
    
    var body: some View {
        VStack(spacing: AppTheme.Spacing.lg) {
            Image(systemName: icon)
                .font(.system(size: 60))
                .foregroundColor(AppTheme.Colors.textTertiary)
            
            VStack(spacing: AppTheme.Spacing.sm) {
                Text(title)
                    .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                    .foregroundColor(AppTheme.Colors.textPrimary)
                
                Text(message)
                    .font(.system(size: AppTheme.FontSize.body))
                    .foregroundColor(AppTheme.Colors.textSecondary)
                    .multilineTextAlignment(.center)
            }
            
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                }
                .primaryButtonStyle()
                .padding(.horizontal, AppTheme.Spacing.xl)
            }
        }
        .padding(AppTheme.Spacing.xl)
    }
}

#Preview {
    EmptyStateView(
        icon: "tray",
        title: "No Expenses Yet",
        message: "Start tracking your expenses to see insights and analytics",
        actionTitle: "Add Expense",
        action: {}
    )
    .background(AppTheme.Colors.background1)
}
