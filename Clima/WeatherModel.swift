//
//  WeatherModel.swift
//  Clima
//
//  Created by Carla Ribeiro da Fonseca on 14/12/2026.
//  Copyright © 2026 App Brewery. All rights reserved.
//

import Foundation

struct WeatherModel {
    let conditionCode: Int
    let cityName: String
    let temperature: Double
    let isDay: Bool
    
    var conditionName: String {
        switch conditionCode {
        case 1000:
            return isDay ? "sun.max" : "moon"
        case 1003...1009:
            return isDay ? "cloud.sun" : "cloud.moon"
        case 1012...1048:
            return isDay ? "sun.haze" : "moon.haze"
        case 1063:
            return "cloud.drizzle"
        default:
            return "sun.max"
        }
    }
    
    var temperatureString: String {
        return String(format: "%.1f", temperature)
    }
}
