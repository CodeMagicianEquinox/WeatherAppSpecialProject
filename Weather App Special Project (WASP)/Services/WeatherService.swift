//
//  WeatherService.swift
//  Weather App Special Project (WASP)
//
//  Created by Tim Terrance on 5/31/26.
//

import Foundation

struct WeatherService {
    func fetchWeather(lat: Double, lon: Double) async throws -> WeatherModel {
        var components = URLComponents(string: "https://api.open-meteo.com/v1/forecast")
        components?.queryItems = [
            URLQueryItem(name: "latitude", value: String(lat)),
            URLQueryItem(name: "longitude", value: String(lon)),
            URLQueryItem(name: "current", value: "temperature_2m,wind_speed_10m,weather_code")
        ]

        guard let url = components?.url else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(WeatherModel.self, from: data)
    }
}
