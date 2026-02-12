//
//  StatCard.swift
//  BN-Budgetra
//
//  Reusable stat card component
//

import SwiftUI

struct StatCard: View {
    let icon: String
    let title: String
    let value: String
    let subtitle: String?
    let color: Color
    
    init(icon: String, title: String, value: String, subtitle: String? = nil, color: Color = AppTheme.Colors.primary) {
        self.icon = icon
        self.title = title
        self.value = value
        self.subtitle = subtitle
        self.color = color
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            HStack {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(color)
                
                Spacer()
            }
            
            Text(title)
                .font(.system(size: AppTheme.FontSize.small))
                .foregroundColor(AppTheme.Colors.textSecondary)
            
            Text(value)
                .font(.system(size: AppTheme.FontSize.large, weight: .bold))
                .foregroundColor(AppTheme.Colors.textPrimary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            
            if let subtitle = subtitle {
                Text(subtitle)
                    .font(.system(size: AppTheme.FontSize.small))
                    .foregroundColor(color)
            }
        }
        .padding(AppTheme.Spacing.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.Colors.background2.opacity(0.5))
        .cornerRadius(AppTheme.CornerRadius.md)
    }
}

#Preview {
    HStack {
        StatCard(
            icon: "dollarsign.circle.fill",
            title: "Total Spent",
            value: "$2,345.00",
            subtitle: "+12% from last month",
            color: AppTheme.Colors.accent
        )
        
        StatCard(
            icon: "arrow.down.circle.fill",
            title: "Savings",
            value: "$1,200.00",
            color: AppTheme.Colors.primary
        )
    }
    .padding()
    .background(AppTheme.Colors.background1)
}
