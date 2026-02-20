//
//  NetworkProvider.swift
//  RGBullEyes
//
//  Created by Pooyan J on 2/19/26.
//

import Foundation

protocol Request {
    func request<T: Decodable>(endpoint: Routes) async throws -> T?
}

class NetworkProvider: Request {
    
    enum NetworkError: Error, Equatable {
        case urlError
        case invalidResponse
        case statusCode(Int)
        case decodeError
    }
    
    func request<T: Decodable>(endpoint: Routes) async throws -> T? {
        guard let urlRequest = try? endpoint.asURLRequest() else {
            throw NetworkError.urlError
        }
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            print("HTTP STATUS CODE ==>", httpResponse.statusCode)
            throw NetworkError.statusCode(httpResponse.statusCode)
        }
        
        do {
            let decoded = try JSONDecoder().decode(T.self, from: data)
            return decoded
        } catch {
            if let rawJSON = String(data: data, encoding: .utf8) {
                print("❌ RAW JSON RESPONSE:")
                print(rawJSON)
            }
            throw NetworkError.decodeError
        }
    }
}

protocol APICall {
    func fetchCities(query: String) async throws -> [City]?
    func fetchWeather(city: String) async throws -> WeatherResponse?
}

class APICallImp: APICall {
    
    var provider: NetworkProvider
    
    init(provider: NetworkProvider) {
        self.provider = provider
    }
    
    func fetchCities(query: String) async throws -> [City]? {
        return try await provider.request(endpoint: .getCities(query: query))
    }
    
    func fetchWeather(city: String) async throws -> WeatherResponse? {
        return try await provider.request(endpoint: .fetchWeather(city: city))
    }
}
