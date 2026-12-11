//
//  WeatherManager.swift
//  Clima
//
//  Created by Carla Ribeiro da Fonseca on 11/12/2026.
//  Copyright © 2026 App Brewery. All rights reserved.
//

import Foundation

struct WeatherManager {
    let weatherUrl = "https://api.weatherapi.com/v1/current.json?key=86552b33e40549c9b72155236261112&aqi=no2"
    
    func fetchWeather(cityName: String) {
        let urlString = "\(weatherUrl)&q=\(cityName)"
        performRequest(urlString: urlString)
    }
    
    func performRequest(urlString: String) {
        if let url = URL(string: urlString) {
            let session = URLSession(configuration: .default)
            
            let task = session.dataTask(with: url, completionHandler: handle(data:response:error:))
            task.resume()
            
        }
    }
    
    func handle(data: Data?, response: URLResponse?, error: (any Error)?) {
        if (error != nil) {
            print(error!)
            return
        }
        
        if let safeData = data {
            let dataString = String(data: safeData, encoding: .utf8)
            print(dataString!)
        }
    }
}
