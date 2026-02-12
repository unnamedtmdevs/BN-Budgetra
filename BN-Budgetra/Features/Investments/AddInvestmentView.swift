//
//  AddInvestmentView.swift
//  BN-Budgetra
//
//  Add investment form
//

import SwiftUI

struct AddInvestmentView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var dataService = DataService.shared
    
    @State private var name = ""
    @State private var selectedType: InvestmentType = .stocks
    @State private var initialAmount = ""
    @State private var currentValue = ""
    @State private var purchaseDate = Date()
    @State private var notes = ""
    
    var isValid: Bool {
        !name.isEmpty &&
        !initialAmount.isEmpty && Double(initialAmount) != nil && Double(initialAmount)! > 0 &&
        !currentValue.isEmpty && Double(currentValue) != nil && Double(currentValue)! > 0
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.Colors.background1.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: AppTheme.Spacing.xl) {
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            Text("Investment Name")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            TextField("e.g., Apple Stock, Bitcoin", text: $name)
                                .padding()
                                .background(AppTheme.Colors.background2.opacity(0.5))
                                .cornerRadius(AppTheme.CornerRadius.md)
                                .foregroundColor(AppTheme.Colors.textPrimary)
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            Text("Investment Type")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            Picker("Type", selection: $selectedType) {
                                ForEach(InvestmentType.allCases, id: \.self) { type in
                                    Text(type.rawValue).tag(type)
                                }
                            }
                            .pickerStyle(.menu)
                            .padding()
                            .background(AppTheme.Colors.background2.opacity(0.5))
                            .cornerRadius(AppTheme.CornerRadius.md)
                            .colorScheme(.dark)
                        }
                        
                        HStack(spacing: AppTheme.Spacing.md) {
                            VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                                Text("Initial Amount")
                                    .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                                
                                HStack {
                                    Text("$")
                                        .foregroundColor(AppTheme.Colors.textSecondary)
                                    TextField("1000", text: $initialAmount)
                                        .keyboardType(.decimalPad)
                                        .foregroundColor(AppTheme.Colors.textPrimary)
                                }
                                .padding()
                                .background(AppTheme.Colors.background2.opacity(0.5))
                                .cornerRadius(AppTheme.CornerRadius.md)
                            }
                            
                            VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                                Text("Current Value")
                                    .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                                
                                HStack {
                                    Text("$")
                                        .foregroundColor(AppTheme.Colors.textSecondary)
                                    TextField("1200", text: $currentValue)
                                        .keyboardType(.decimalPad)
                                        .foregroundColor(AppTheme.Colors.textPrimary)
                                }
                                .padding()
                                .background(AppTheme.Colors.background2.opacity(0.5))
                                .cornerRadius(AppTheme.CornerRadius.md)
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            Text("Purchase Date")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            DatePicker("", selection: $purchaseDate, displayedComponents: .date)
                                .datePickerStyle(.compact)
                                .padding()
                                .background(AppTheme.Colors.background2.opacity(0.5))
                                .cornerRadius(AppTheme.CornerRadius.md)
                                .colorScheme(.dark)
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            Text("Notes (Optional)")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            TextField("Additional details about this investment", text: $notes)
                                .padding()
                                .background(AppTheme.Colors.background2.opacity(0.5))
                                .cornerRadius(AppTheme.CornerRadius.md)
                                .foregroundColor(AppTheme.Colors.textPrimary)
                        }
                        
                        Button("Add Investment") {
                            addInvestment()
                        }
                        .accentButtonStyle()
                        .disabled(!isValid)
                        .opacity(isValid ? 1 : 0.5)
                    }
                    .padding(AppTheme.Spacing.lg)
                }
            }
            .navigationTitle("Add Investment")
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
    
    private func addInvestment() {
        guard let initialValue = Double(initialAmount),
              let currentVal = Double(currentValue) else { return }
        
        let investment = Investment(
            name: name,
            type: selectedType,
            initialAmount: initialValue,
            currentValue: currentVal,
            purchaseDate: purchaseDate,
            notes: notes
        )
        
        dataService.addInvestment(investment)
        dismiss()
    }
}

struct EditInvestmentView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var dataService = DataService.shared
    
    let investment: Investment
    @State private var currentValue = ""
    
    var isValid: Bool {
        !currentValue.isEmpty && Double(currentValue) != nil && Double(currentValue)! > 0
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.Colors.background1.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: AppTheme.Spacing.xl) {
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                            HStack {
                                ZStack {
                                    Circle()
                                        .fill(AppTheme.Colors.primary.opacity(0.2))
                                        .frame(width: 60, height: 60)
                                    
                                    Image(systemName: investment.type.icon)
                                        .font(.system(size: 28))
                                        .foregroundColor(AppTheme.Colors.primary)
                                }
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(investment.name)
                                        .font(.system(size: AppTheme.FontSize.large, weight: .bold))
                                        .foregroundColor(AppTheme.Colors.textPrimary)
                                    
                                    Text(investment.type.rawValue)
                                        .font(.system(size: AppTheme.FontSize.body))
                                        .foregroundColor(AppTheme.Colors.textSecondary)
                                }
                                
                                Spacer()
                            }
                            .padding(AppTheme.Spacing.lg)
                            .background(AppTheme.Colors.background2.opacity(0.5))
                            .cornerRadius(AppTheme.CornerRadius.md)
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                            Text("Investment Details")
                                .font(.system(size: AppTheme.FontSize.large, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            DetailRow(label: "Initial Investment", value: investment.initialAmount.asCurrency)
                            DetailRow(label: "Purchase Date", value: investment.purchaseDate.formatted(as: "MMM d, yyyy"))
                            
                            if !investment.notes.isEmpty {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Notes")
                                        .font(.system(size: AppTheme.FontSize.small))
                                        .foregroundColor(AppTheme.Colors.textSecondary)
                                    
                                    Text(investment.notes)
                                        .font(.system(size: AppTheme.FontSize.body))
                                        .foregroundColor(AppTheme.Colors.textPrimary)
                                }
                                .padding(AppTheme.Spacing.md)
                                .background(AppTheme.Colors.background2.opacity(0.3))
                                .cornerRadius(AppTheme.CornerRadius.sm)
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                            Text("Update Current Value")
                                .font(.system(size: AppTheme.FontSize.medium, weight: .semibold))
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            Text("Current: \(investment.currentValue.asCurrency)")
                                .font(.system(size: AppTheme.FontSize.body))
                                .foregroundColor(AppTheme.Colors.textSecondary)
                            
                            HStack {
                                Text("$")
                                    .font(.system(size: AppTheme.FontSize.large, weight: .bold))
                                    .foregroundColor(AppTheme.Colors.accent)
                                
                                TextField(String(format: "%.2f", investment.currentValue), text: $currentValue)
                                    .keyboardType(.decimalPad)
                                    .font(.system(size: AppTheme.FontSize.large, weight: .bold))
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                            }
                            .padding()
                            .background(AppTheme.Colors.background2.opacity(0.5))
                            .cornerRadius(AppTheme.CornerRadius.md)
                        }
                        
                        Button("Update Investment") {
                            updateInvestment()
                        }
                        .accentButtonStyle()
                        .disabled(!isValid)
                        .opacity(isValid ? 1 : 0.5)
                    }
                    .padding(AppTheme.Spacing.lg)
                }
            }
            .navigationTitle("Edit Investment")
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
        .onAppear {
            currentValue = String(format: "%.2f", investment.currentValue)
        }
    }
    
    private func updateInvestment() {
        guard let newValue = Double(currentValue) else { return }
        
        var updatedInvestment = investment
        updatedInvestment.currentValue = newValue
        
        dataService.updateInvestment(updatedInvestment)
        dismiss()
    }
}

struct DetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: AppTheme.FontSize.body))
                .foregroundColor(AppTheme.Colors.textSecondary)
            
            Spacer()
            
            Text(value)
                .font(.system(size: AppTheme.FontSize.body, weight: .medium))
                .foregroundColor(AppTheme.Colors.textPrimary)
        }
        .padding(AppTheme.Spacing.md)
        .background(AppTheme.Colors.background2.opacity(0.3))
        .cornerRadius(AppTheme.CornerRadius.sm)
    }
}

#Preview {
    AddInvestmentView()
}
