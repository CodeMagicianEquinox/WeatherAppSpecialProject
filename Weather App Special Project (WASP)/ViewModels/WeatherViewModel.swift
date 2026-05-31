//
//  WeatherViewModel.swift
//  Weather App Special Project (WASP)
//
//  Created by Tim Terrance on 5/31/26.
//

import CoreLocation
import Foundation
import Observation

@Observable
@MainActor
class WeatherViewModel {
    var weather: WeatherModel?
    var isLoading = false
    var errorMessage: String?

    private let locationService = LocationService()
    private let weatherService = WeatherService()

    func loadWeather() async {
        isLoading = true
        errorMessage = nil
        locationService.requestLocation()

        do {
            let coord = try await waitForCoordinate()
            weather = try await weatherService.fetchWeather(
                lat: coord.latitude,
                lon: coord.longitude
            )
        } catch {
            errorMessage = locationService.errorMessage ?? error.localizedDescription
        }

        isLoading = false
    }

    private func waitForCoordinate() async throws -> LocationCoordinate {
        for _ in 0..<30 {
            if let coordinate = locationService.coordinate {
                return LocationCoordinate(
                    latitude: coordinate.latitude,
                    longitude: coordinate.longitude
                )
            }

            if let errorMessage = locationService.errorMessage {
                throw WeatherViewModelError.location(errorMessage)
            }

            try await Task.sleep(for: .milliseconds(250))
        }

        throw WeatherViewModelError.location("Waiting for location...")
    }
}

private struct LocationCoordinate {
    let latitude: Double
    let longitude: Double
}

private enum WeatherViewModelError: LocalizedError {
    case location(String)

    var errorDescription: String? {
        switch self {
        case .location(let message):
            message
        }
    }
}
