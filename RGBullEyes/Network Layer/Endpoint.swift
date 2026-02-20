//
//  Endpoint.swift
//  RGBullEyes
//
//  Created by Pooyan J on 2/18/26.
//

import Foundation

protocol Endpoint {
    var timeOutDuration: TimeInterval { get }
    var method: String { get }
    var header: String? { get }
    var body: String? { get }
    var url: URL { get }
    var queryItems: [URLQueryItem]? { get }
    func asURLRequest() throws -> URLRequest
}

extension Endpoint {
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: self.url)
        urlRequest.httpMethod = self.method
        urlRequest.timeoutInterval = self.timeOutDuration
        
        // Set header if available
        if let header = self.header {
            urlRequest.setValue(header, forHTTPHeaderField: "Content-Type")
        }
        
        // Set body if available
        if let body = self.body {
            urlRequest.httpBody = body.data(using: .utf8)
        }
        
        // Add query items if available
        if let queryItems = self.queryItems {
            var urlComponents = URLComponents(url: self.url, resolvingAgainstBaseURL: false)
            urlComponents?.queryItems = queryItems
            if let modifiedURL = urlComponents?.url {
                urlRequest.url = modifiedURL
            }
        }
        
        return urlRequest
    }
}

enum Routes: Endpoint {
    
    var header: String? {
        switch self {
        case .getCities:
            nil
        case .fetchWeather:
            nil
        }
    }
    
    var body: String? {
        switch self {
        case .getCities:
            nil
        case .fetchWeather:
            nil
        }
    }
    
    var timeOutDuration: TimeInterval {
        switch self {
        case .getCities:
            return 30
        case .fetchWeather:
            return 30
        }
    }
    
    var method: String {
        switch self {
        case .getCities, .fetchWeather:
            "GET"
        }
    }
    
    var url: URL {
        switch self {
        case .getCities(let query):
            URL(string: "https://api.weatherapi.com/v1/search.json?key=ec51c5f169d2409b85293311210511&q=\(query)")!
        case .fetchWeather(let city):
            URL(string: "https://api.weatherapi.com/v1/forecast.json?key=ec51c5f169d2409b85293311210511&q=\(city)&days=1&aqi=no&alerts=no")!
        }
    }
    
    var queryItems: [URLQueryItem]? {
        switch self {
        case .getCities:
            nil
        case .fetchWeather:
            nil
        }
    }
    
    case getCities(query: String)
    case fetchWeather(city: String)
}
