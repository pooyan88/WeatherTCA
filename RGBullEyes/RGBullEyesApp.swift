//
//  RGBullEyesApp.swift
//  RGBullEyes
//
//  Created by Pooyan J on 2/11/26.
//

import SwiftUI
import ComposableArchitecture

@main
struct RGBullEyesApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(store: .init(initialState: WeatherReducer.State(), reducer: {
                WeatherReducer()
            }))
        }
    }
}
