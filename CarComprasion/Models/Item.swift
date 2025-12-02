//
//  Item.swift
//  CarComparison
//
//  Created by Onur İldeniz on 27.11.2025.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
