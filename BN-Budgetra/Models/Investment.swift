//
//  Investment.swift
//  BN-Budgetra
//
//  Investment model
//

import Foundation

enum InvestmentType: String, CaseIterable, Codable {
    case stocks = "Stocks"
    case bonds = "Bonds"
    case crypto = "Cryptocurrency"
    case realEstate = "Real Estate"
    case mutualFunds = "Mutual Funds"
    case etf = "ETF"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .stocks: return "chart.line.uptrend.xyaxis"
        case .bonds: return "doc.text"
        case .crypto: return "bitcoinsign.circle"
        case .realEstate: return "house.fill"
        case .mutualFunds: return "chart.pie.fill"
        case .etf: return "chart.bar.fill"
        case .other: return "dollarsign.circle"
        }
    }
}

struct Investment: Identifiable, Codable {
    var id: UUID
    var name: String
    var type: InvestmentType
    var initialAmount: Double
    var currentValue: Double
    var purchaseDate: Date
    var notes: String
    
    var returnAmount: Double {
        currentValue - initialAmount
    }
    
    var returnPercentage: Double {
        guard initialAmount > 0 else { return 0 }
        return ((currentValue - initialAmount) / initialAmount) * 100
    }
    
    var isProfit: Bool {
        returnAmount >= 0
    }
    
    init(id: UUID = UUID(), name: String, type: InvestmentType, initialAmount: Double, currentValue: Double, purchaseDate: Date = Date(), notes: String = "") {
        self.id = id
        self.name = name
        self.type = type
        self.initialAmount = initialAmount
        self.currentValue = currentValue
        self.purchaseDate = purchaseDate
        self.notes = notes
    }
}
