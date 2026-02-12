//
//  AddBudgetView.swift
//  BN-Budgetra
//
//  Add budget form
//

import SwiftUI

struct AddBudgetView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var dataService = DataService.shared
    
    @State private var selectedCategory: ExpenseCategory = .food
    @State private var limitAmount = ""
    @State private var selectedPeriod: BudgetPeriod = .monthly
    @State private var startDate = Date()
    @State private var alertThreshold: Double = 80
    
    var isValid: Bool {
        !limitAmount.isEmpty && Double(limitAmount) != nil && Double(limitAmount)! > 0
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.Colors.background1.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: AppTheme.Spacing.xl) {
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            Text("Category")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            LazyVGrid(columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ], spacing: AppTheme.Spacing.md) {
                                ForEach(ExpenseCategory.allCases, id: \.self) { category in
                                    CategoryButton(
                                        category: category,
                                        isSelected: selectedCategory == category
                                    ) {
                                        selectedCategory = category
                                    }
                                }
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            Text("Budget Limit")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            HStack {
                                Text("$")
                                    .font(.system(size: AppTheme.FontSize.large, weight: .bold))
                                    .foregroundColor(AppTheme.Colors.accent)
                                
                                TextField("500", text: $limitAmount)
                                    .keyboardType(.decimalPad)
                                    .font(.system(size: AppTheme.FontSize.large, weight: .bold))
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                            }
                            .padding()
                            .background(AppTheme.Colors.background2.opacity(0.5))
                            .cornerRadius(AppTheme.CornerRadius.md)
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            Text("Budget Period")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            Picker("Period", selection: $selectedPeriod) {
                                ForEach(BudgetPeriod.allCases, id: \.self) { period in
                                    Text(period.rawValue).tag(period)
                                }
                            }
                            .pickerStyle(.segmented)
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            Text("Start Date")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            DatePicker("", selection: $startDate, displayedComponents: .date)
                                .datePickerStyle(.compact)
                                .padding()
                                .background(AppTheme.Colors.background2.opacity(0.5))
                                .cornerRadius(AppTheme.CornerRadius.md)
                                .colorScheme(.dark)
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            HStack {
                                Text("Alert Threshold")
                                    .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                                
                                Spacer()
                                
                                Text("\(Int(alertThreshold))%")
                                    .font(.system(size: AppTheme.FontSize.medium, weight: .bold))
                                    .foregroundColor(AppTheme.Colors.accent)
                            }
                            
                            Text("Get notified when spending reaches this percentage of your budget")
                                .font(.system(size: AppTheme.FontSize.small))
                                .foregroundColor(AppTheme.Colors.textSecondary)
                            
                            Slider(value: $alertThreshold, in: 50...100, step: 5)
                                .accentColor(AppTheme.Colors.accent)
                        }
                        .padding(AppTheme.Spacing.lg)
                        .background(AppTheme.Colors.background2.opacity(0.5))
                        .cornerRadius(AppTheme.CornerRadius.md)
                        
                        Button("Create Budget") {
                            addBudget()
                        }
                        .accentButtonStyle()
                        .disabled(!isValid)
                        .opacity(isValid ? 1 : 0.5)
                    }
                    .padding(AppTheme.Spacing.lg)
                }
            }
            .navigationTitle("Create Budget")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(AppTheme.Colors.textSecondary)
                }
            }
        }
    }
    
    private func addBudget() {
        guard let limit = Double(limitAmount) else { return }
        
        let budget = Budget(
            category: selectedCategory,
            limit: limit,
            period: selectedPeriod,
            startDate: startDate.startOfDay,
            alertThreshold: alertThreshold
        )
        
        dataService.addBudget(budget)
        dismiss()
    }
}

#Preview {
    AddBudgetView()
}
