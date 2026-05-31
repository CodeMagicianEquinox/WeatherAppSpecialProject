//
//  WeatherModel.swift
//  Weather App Special Project (WASP)
//
//  Created by Tim Terrance on 5/31/26.
//

import Foundation

struct WeatherModel: Codable {
    let current: CurrentWeather
}

struct CurrentWeather: Codable {
    let temperature2m: Double
    let windspeed10m: Double
    let weathercode: Int

    enum CodingKeys: String, CodingKey {
        case temperature2m = "temperature_2m"
        case windspeed10m = "wind_speed_10m"
        case weathercode = "weather_code"
    }
}
