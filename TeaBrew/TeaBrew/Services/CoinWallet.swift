//
//  CoinWallet.swift
//  TeaBrew
//
//  Created by anshu Li on 04/12/26.
//

import Foundation

/// All leaf coin rules in one place.
///
/// Pure logic: no Core Data and no SwiftUI, only numbers in and numbers out.
/// This keeps the rules out of the views and makes them easy to unit test.
enum CoinWallet {
    
    /// Price to delete one record from the Time Line
    static let deleteRecordCost: Int16 = 60
    
    /// Result of trying to spend coins
    enum SpendResult: Equatable {
        /// Payment done; contains the balance after paying
        case success(newBalance: Int16)
        /// Not enough coins; contains how many coins are missing
        case notEnough(missing: Int16)
    }
    
    /// Coins earned for a completed study session: 1 coin per full minute
    /// - Parameter seconds: Length of the session in seconds
    static func reward(forStudySeconds seconds: Double) -> Int {
        max(0, Int(seconds / 60))
    }
    
    /// Adds coins without crashing on overflow.
    ///
    /// The balance is stored as `Int16` (max 32767). The sum is computed in `Int`
    /// and clamped, so it stops at the maximum instead of crashing.
    static func adding(_ amount: Int, to balance: Int16) -> Int16 {
        Int16(clamping: Int(balance) + amount)
    }
    
    /// Checks whether a price can be paid and returns the new balance.
    ///
    /// Having exactly the price is enough (`>=`).
    static func spend(_ price: Int16, from balance: Int16) -> SpendResult {
        guard balance >= price else {
            return .notEnough(missing: price - balance)
        }
        return .success(newBalance: balance - price)
    }
}
