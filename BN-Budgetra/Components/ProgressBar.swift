//
//  ProgressBar.swift
//  BN-Budgetra
//
//  Progress bar component
//

import SwiftUI

struct ProgressBar: View {
    let progress: Double
    let color: Color
    let backgroundColor: Color
    
    init(progress: Double, color: Color = AppTheme.Colors.accent, backgroundColor: Color = AppTheme.Colors.background2.opacity(0.3)) {
        self.progress = min(max(progress, 0), 100)
        self.color = color
        self.backgroundColor = backgroundColor
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Rectangle()
                    .fill(backgroundColor)
                    .frame(height: 8)
                    .cornerRadius(4)
                
                Rectangle()
                    .fill(color)
                    .frame(width: geometry.size.width * (progress / 100), height: 8)
                    .cornerRadius(4)
            }
        }
        .frame(height: 8)
    }
}

#Preview {
    VStack(spacing: 20) {
        ProgressBar(progress: 25)
        ProgressBar(progress: 50, color: .green)
        ProgressBar(progress: 75, color: .orange)
        ProgressBar(progress: 90, color: .red)
    }
    .padding()
    .background(AppTheme.Colors.background1)
}
