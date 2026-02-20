//
//  CityResponse.swift
//  RGBullEyes
//
//  Created by Pooyan J on 2/19/26.
//

import Foundation

struct City: Identifiable, Equatable, Codable {
    var id: Int
    var name: String
    var region: String
}
