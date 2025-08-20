//
//  SortType.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 1.04.2025.
//

import SwiftUI

enum SortType: String, CaseIterable {
    case price = "Price"
    case marketCap = "Market Cap"
    case volume = "24h Vol"
    case change = "Change"
    case listedAt = "Listed At"
}
