//
//  PreviewDevices.swift
//  BN-Budgetra
//
//  Preview configurations for different device sizes
//

import SwiftUI

struct PreviewDevice_Wrapper {
    static let iPhoneSE = "iPhone SE (3rd generation)"
    static let iPhone15ProMax = "iPhone 15 Pro Max"
    static let iPadAir11 = "iPad Air 11-inch (M2)"
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            MainTabView()
                .previewDevice(PreviewDevice(rawValue: "iPhone SE (3rd generation)"))
                .previewDisplayName("iPhone SE")
            
            MainTabView()
                .previewDevice(PreviewDevice(rawValue: "iPhone 15 Pro Max"))
                .previewDisplayName("iPhone 15 Pro Max")
            
            MainTabView()
                .previewDevice(PreviewDevice(rawValue: "iPad Air 11-inch (M2)"))
                .previewDisplayName("iPad Air 11-inch")
        }
    }
}
