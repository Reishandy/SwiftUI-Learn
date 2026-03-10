//
//  ContentView.swift
//  SwiftUI-Learn
//
//  Created by Muhammad Akbar Reishandy on 10/03/26.
//

import SwiftUI

let gradientColors: [Color] = [
    .gradientTop,
    .gradientBottom
]

struct ContentView: View {
    var body: some View {
        TabView {
            WelcomeScreen()
            FeaturesScreen()
            FirstScreen()
            DiceScreen()
        }
        .background(Gradient(colors: gradientColors))
        .foregroundStyle(.white)
        .tabViewStyle(.page)
    }
}

#Preview {
    ContentView()
}
