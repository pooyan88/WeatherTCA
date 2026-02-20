//
//  WeatherResponse.swift
//  RGBullEyes
//
//  Created by Pooyan J on 2/20/26.
//

import Foundation

// MARK: - WeatherResponse
struct WeatherResponse: Codable, Equatable, Identifiable {
    var id: UUID
    let location: Location
    let current: Current
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID()
        self.location = try container.decode(Location.self, forKey: .location)
        self.current = try container.decode(Current.self, forKey: .current)
    }
}

// MARK: - Location
struct Location: Codable, Equatable {
    let name: String
    let region: String
    let country: String
    let lat: Double
    let lon: Double
    let localtime: String
}

// MARK: - Current
struct Current: Codable, Equatable {
    let tempC: Double
    let condition: Condition

    enum CodingKeys: String, CodingKey {
        case tempC = "temp_c"
        case condition
    }
}

// MARK: - Condition
struct Condition: Codable, Equatable {
    let text: String
}
