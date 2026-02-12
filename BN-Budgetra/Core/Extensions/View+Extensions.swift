//
//  View+Extensions.swift
//  BN-Budgetra
//
//  View extensions for common modifiers
//

import SwiftUI

extension View {
    // MARK: - Card Style
    func cardStyle(padding: CGFloat = AppTheme.Spacing.lg) -> some View {
        self
            .padding(padding)
            .background(AppTheme.Colors.background2.opacity(0.5))
            .cornerRadius(AppTheme.CornerRadius.md)
    }
    
    // MARK: - Primary Button Style
    func primaryButtonStyle() -> some View {
        self
            .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
            .foregroundColor(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .background(AppTheme.Colors.primary)
            .cornerRadius(AppTheme.CornerRadius.md)
    }
    
    // MARK: - Accent Button Style
    func accentButtonStyle() -> some View {
        self
            .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
            .foregroundColor(AppTheme.Colors.background2)
            .padding()
            .frame(maxWidth: .infinity)
            .background(AppTheme.Colors.accent)
            .cornerRadius(AppTheme.CornerRadius.md)
    }
    
    // MARK: - Secondary Button Style
    func secondaryButtonStyle() -> some View {
        self
            .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
            .foregroundColor(AppTheme.Colors.textPrimary)
            .padding()
            .frame(maxWidth: .infinity)
            .background(AppTheme.Colors.background2.opacity(0.5))
            .cornerRadius(AppTheme.CornerRadius.md)
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.CornerRadius.md)
                    .stroke(AppTheme.Colors.primary, lineWidth: 1)
            )
    }
}
