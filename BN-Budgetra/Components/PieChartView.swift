//
//  PieChartView.swift
//  BN-Budgetra
//
//  Pie chart component for expense visualization
//

import SwiftUI

struct PieChartView: View {
    let data: [PieSliceData]
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ForEach(0..<data.count, id: \.self) { index in
                    PieSliceView(
                        pieSliceData: data[index],
                        startAngle: startAngle(for: index),
                        endAngle: endAngle(for: index)
                    )
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
        }
        .aspectRatio(1, contentMode: .fit)
    }
    
    private func startAngle(for index: Int) -> Angle {
        let total = data.reduce(0) { $0 + $1.value }
        guard total > 0 else { return .degrees(0) }
        
        var angle: Double = 0
        for i in 0..<index {
            angle += (data[i].value / total) * 360
        }
        return .degrees(angle - 90)
    }
    
    private func endAngle(for index: Int) -> Angle {
        let total = data.reduce(0) { $0 + $1.value }
        guard total > 0 else { return .degrees(0) }
        
        var angle: Double = 0
        for i in 0...index {
            angle += (data[i].value / total) * 360
        }
        return .degrees(angle - 90)
    }
}

struct PieSliceView: View {
    let pieSliceData: PieSliceData
    let startAngle: Angle
    let endAngle: Angle
    
    var body: some View {
        GeometryReader { geometry in
            Path { path in
                let width = min(geometry.size.width, geometry.size.height)
                let center = CGPoint(x: geometry.size.width / 2, y: geometry.size.height / 2)
                let radius = width / 2
                
                path.move(to: center)
                path.addArc(
                    center: center,
                    radius: radius,
                    startAngle: startAngle,
                    endAngle: endAngle,
                    clockwise: false
                )
                path.closeSubpath()
            }
            .fill(pieSliceData.color)
        }
    }
}

struct PieSliceData: Identifiable {
    let id = UUID()
    let value: Double
    let color: Color
    let label: String
}

#Preview {
    PieChartView(data: [
        PieSliceData(value: 300, color: .red, label: "Food"),
        PieSliceData(value: 200, color: .blue, label: "Transport"),
        PieSliceData(value: 150, color: .green, label: "Shopping"),
        PieSliceData(value: 100, color: .orange, label: "Entertainment")
    ])
    .frame(width: 200, height: 200)
    .padding()
    .background(Color.black)
}
