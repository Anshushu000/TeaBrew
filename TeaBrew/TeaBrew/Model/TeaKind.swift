//
//  TeaKind.swift
//  TeaBrew
//
//  Created by anshu Li on 04/12/26.
//

import Foundation

/// The teas available in the app.
///
/// The raw value matches the index used by the tea picker (`selectedTea`).
enum TeaKind: Int, CaseIterable {
    case green = 0
    case black = 1
    case white = 2
    
    /// Display name
    var name: String {
        switch self {
        case .green: return "Green Tea"
        case .black: return "Black Tea"
        case .white: return "White Tea"
        }
    }
    
    /// Price in leaf coins to unlock the tea (green tea is free)
    var price: Int16 {
        switch self {
        case .green: return 0
        case .black: return 100
        case .white: return 1000
        }
    }
    
    /// Tea for a picker index; falls back to green tea for unknown values
    init(index: Int) {
        self = TeaKind(rawValue: index) ?? .green
    }
}
