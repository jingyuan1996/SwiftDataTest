//
//  Item.swift
//  SwiftDataTest
//
//  Created by Jingyuan Chew on 2026/2/24.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    var name: String
    
    init(timestamp: Date = .now, name: String = "新項目") {
        self.timestamp = timestamp
        self.name = name
    }
}


