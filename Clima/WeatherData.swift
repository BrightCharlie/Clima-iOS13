//
//  WeatherData.swift
//  Clima
//
//  Created by Carla Ribeiro da Fonseca on 14/12/2026.
//  Copyright © 2026 App Brewery. All rights reserved.
//

import Foundation

struct WeatherData: Decodable {
    let location: Location
    let current: Current
}

struct Location: Decodable {
    let name: String
    let region: String
    let country: String
    let lat: Double
    let lon: Double
    let tz_id: String
    let localtime_epoch: UInt64
    let localtime: String
}

struct Current: Decodable {
    let last_updated_epoch: UInt32
    let last_updated: String
    let temp_c: Double
    let temp_f: Double
    let is_day: Int
    let condition: Condition
}

struct Condition: Decodable {
    let text: String
    let icon: String
    let code: Int
}
