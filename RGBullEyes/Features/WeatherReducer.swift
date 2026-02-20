//
//  WeatherReducer.swift
//  RGBullEyes
//
//  Created by Pooyan J on 2/19/26.
//

import ComposableArchitecture

struct WeatherReducer: Reducer {
    
    var service = APICallImp(provider: NetworkProvider())
    
    struct State: Equatable {
        var isLoading = false
        var cities: [City] = []
        var fetchedWeathers: [WeatherResponse] = []
        var query = ""
        var selectedCityName = ""
    }
    
    enum Action {
        case fetchCities
        case fetchCitiesResponse([City])
        case queryChanged(String)
        case citySelected(String)
        case fetchWeatherForCity(String)
        case updateWeather(WeatherResponse?)
    }
    
    func reduce(into state: inout State, action: Action) -> Effect<Action> {
        switch action {

        case .queryChanged(let text):
            state.query = text
            if text.isEmpty {
                state.cities = []
            }
            return .none

        case .fetchCities:
            state.isLoading = true
            state.cities = []
            let query = state.query
            return .run { send in
                let cities = try await service.fetchCities(query: query)
                if let cities {
                    await send(.fetchCitiesResponse(cities))
                } else {
                    await send(.fetchCitiesResponse([]))
                }
            }

        case .fetchCitiesResponse(let cities):
            state.isLoading = false
            state.cities = cities
            return .none
            
        case .citySelected(let city):
            state.isLoading = false
            state.selectedCityName = city
            print("SELECTED CITY ===> \(city)")
            return .none
        case .fetchWeatherForCity(let city):
            state.isLoading = true
            return .run { send in
                do {
                    let weather = try await service.fetchWeather(city: city)
                    await send(.updateWeather(weather))
                } catch {
                    print("Weather fetch failed:", error)
                    await send(.updateWeather(nil))
                }
            }
        case .updateWeather(let weather):
            state.isLoading = false
            if let weather {
                state.cities = []
                state.fetchedWeathers.append(weather)
                print("ALL FETCHED WEATHERS ===>", state.fetchedWeathers)
                return .none
            } else {
                state.isLoading = false
                state.cities = []
                print("failed to append")
                return .none
            }
        }
    }
}
