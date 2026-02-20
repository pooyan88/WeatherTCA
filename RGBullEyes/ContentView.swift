//
//  ContentView.swift
//  RGBullEyes
//
//  Created by Pooyan J on 2/11/26.
//

import SwiftUI
import ComposableArchitecture

struct ContentView: View {
    @Bindable var store: StoreOf<WeatherReducer>
    var body: some View {
        WithViewStore(store, observe: {$0}) { viewStore in
            VStack {
                TextField(
                    "Search city",
                    text: viewStore.binding(
                        get: \.query,
                        send: WeatherReducer.Action.queryChanged
                    )
                ).padding()
                .frame(height: 50)
                .overlay {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.clear)
                        .stroke(Color.gray, lineWidth: 1)
                }
                
                Button("Search") {
                    viewStore.send(.fetchCities)
                }
                if viewStore.isLoading {
                    ProgressView()
                }
                ForEach(viewStore.cities) { city in
                    CityListView(city: city) { city in
                        print("Tapped on \(city.name)")
                        viewStore.send(.citySelected(city.name))
                        viewStore.send(.fetchWeatherForCity(city.name))
                    }
                }
                if viewStore.fetchedWeathers.isEmpty == false {
                    WeatherGridView(weathers: viewStore.fetchedWeathers)
                }
            }.padding()
        }
    }
}

struct CityListView: View {
    
    var city: City
    var onTapGesture: ((City) -> Void)?
    
    var body: some View {
        HStack {
            Text(city.name)
            Spacer()
            Text(city.region)
        }
        .padding()
        .onTapGesture { _ in
            onTapGesture?(city)
        }
    }
}

struct WeatherGridView: View {
    let weathers: [WeatherResponse]

    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(weathers, id: \.id) { weather in
                    WeatherCardView(weather: weather)
                }
            }
            .padding()
        }
    }
}

struct WeatherCardView: View {
    let weather: WeatherResponse

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(weather.location.name)
                .font(.headline)

            Text("\(weather.current.tempC)")
                .font(.largeTitle)
                .bold()

            Text(weather.current.condition.text)
                .font(.subheadline)
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 12)
                .stroke(lineWidth: 1)
        }
    }
}
