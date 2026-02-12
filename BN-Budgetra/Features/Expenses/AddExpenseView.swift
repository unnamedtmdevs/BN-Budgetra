//
//  AddExpenseView.swift
//  BN-Budgetra
//
//  Add expense form
//

import SwiftUI

struct AddExpenseView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var dataService = DataService.shared
    
    @State private var amount = ""
    @State private var selectedCategory: ExpenseCategory = .food
    @State private var note = ""
    @State private var date = Date()
    
    var isValid: Bool {
        !amount.isEmpty && Double(amount) != nil && Double(amount)! > 0 && !note.isEmpty
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.Colors.background1.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: AppTheme.Spacing.xl) {
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            Text("Amount")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            HStack {
                                Text("$")
                                    .font(.system(size: AppTheme.FontSize.large, weight: .bold))
                                    .foregroundColor(AppTheme.Colors.accent)
                                
                                TextField("0.00", text: $amount)
                                    .keyboardType(.decimalPad)
                                    .font(.system(size: AppTheme.FontSize.large, weight: .bold))
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                            }
                            .padding()
                            .background(AppTheme.Colors.background2.opacity(0.5))
                            .cornerRadius(AppTheme.CornerRadius.md)
                        }
                        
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
                            Text("Note")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            TextField("What was this expense for?", text: $note)
                                .padding()
                                .background(AppTheme.Colors.background2.opacity(0.5))
                                .cornerRadius(AppTheme.CornerRadius.md)
                                .foregroundColor(AppTheme.Colors.textPrimary)
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            Text("Date")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            DatePicker("", selection: $date, displayedComponents: .date)
                                .datePickerStyle(.compact)
                                .padding()
                                .background(AppTheme.Colors.background2.opacity(0.5))
                                .cornerRadius(AppTheme.CornerRadius.md)
                                .colorScheme(.dark)
                        }
                        
                        Button("Add Expense") {
                            addExpense()
                        }
                        .accentButtonStyle()
                        .disabled(!isValid)
                        .opacity(isValid ? 1 : 0.5)
                    }
                    .padding(AppTheme.Spacing.lg)
                }
            }
            .navigationTitle("Add Expense")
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
    
    private func addExpense() {
        guard let amountValue = Double(amount) else { return }
        
        let expense = Expense(
            amount: amountValue,
            category: selectedCategory,
            note: note,
            date: date
        )
        
        dataService.addExpense(expense)
        dismiss()
    }
}

struct CategoryButton: View {
    let category: ExpenseCategory
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: AppTheme.Spacing.sm) {
                ZStack {
                    Circle()
                        .fill(Color(hex: category.colorHex).opacity(isSelected ? 0.3 : 0.1))
                        .frame(width: 50, height: 50)
                    
                    Image(systemName: category.icon)
                        .font(.system(size: 22))
                        .foregroundColor(Color(hex: category.colorHex))
                }
                
                Text(category.rawValue.split(separator: " ").first ?? "")
                    .font(.system(size: AppTheme.FontSize.small))
                    .foregroundColor(AppTheme.Colors.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .padding(AppTheme.Spacing.sm)
            .frame(maxWidth: .infinity)
            .background(
                isSelected ? AppTheme.Colors.primary.opacity(0.2) : AppTheme.Colors.background2.opacity(0.3)
            )
            .cornerRadius(AppTheme.CornerRadius.md)
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.CornerRadius.md)
                    .stroke(isSelected ? AppTheme.Colors.primary : Color.clear, lineWidth: 2)
            )
        }
    }
}

#Preview {
    AddExpenseView()
}
