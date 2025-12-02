//
//  Car.swift
//  CarComparison
//
//  Created by Onur İldeniz on 27.11.2025.
//

import Foundation

struct Car: Identifiable, Codable {
    var id: UUID
    var brand: String
    var model: String
    var year: Int
    var horsepower: Int
    var engine: String
    var fuel: String
    var price: Int
    var image: String
}
