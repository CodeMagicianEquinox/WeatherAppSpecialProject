//
//  WeatherView.swift
//  Weather App Special Project (WASP)
//
//  Created by Tim Terrance on 5/31/26.
//

import SwiftUI

struct WeatherView: View {
    @State private var viewModel = WeatherViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                if viewModel.isLoading {
                    ProgressView("Fetching weather...")
                } else if let weather = viewModel.weather {
                    Image(systemName: icon(for: weather.current.weathercode))
                        .font(.system(size: 80))
                        .foregroundStyle(.yellow)

                    Text("\(weather.current.temperature2m, specifier: "%.1f") C")
                        .font(.largeTitle.bold())

                    Text("Wind: \(weather.current.windspeed10m, specifier: "%.0f") km/h")
                        .foregroundStyle(.secondary)
                } else if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.red)
                } else {
                    Text("Weather is ready to load.")
                        .foregroundStyle(.secondary)
                }
            }
            .padding()
            .navigationTitle("Local Weather")
            .toolbar {
                Button {
                    Task {
                        await viewModel.loadWeather()
                    }
                } label: {
                    Label("Refresh", systemImage: "arrow.clockwise")
                }
                .disabled(viewModel.isLoading)
            }
            .task {
                await viewModel.loadWeather()
            }
        }
    }

    private func icon(for weatherCode: Int) -> String {
        switch weatherCode {
        case 0:
            "sun.max.fill"
        case 1, 2:
            "cloud.sun.fill"
        case 3:
            "cloud.fill"
        case 45, 48:
            "cloud.fog.fill"
        case 51, 53, 55, 56, 57:
            "cloud.drizzle.fill"
        case 61, 63, 65, 66, 67, 80, 81, 82:
            "cloud.rain.fill"
        case 71, 73, 75, 77, 85, 86:
            "cloud.snow.fill"
        case 95, 96, 99:
            "cloud.bolt.rain.fill"
        default:
            "questionmark.circle.fill"
        }
    }
}

#Preview {
    WeatherView()
}
