//
//  ContentView.swift
//  SwiftUI-Learn
//
//  Created by Muhammad Akbar Reishandy on 10/03/26.
//

import SwiftUI
import SwiftData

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
            PickAPalScreen()
            DataScreen()
            BirthdayScreen()
        }
        .background(Gradient(colors: gradientColors))
        .tabViewStyle(.page)
        .modelContainer(for: Friend.self)
    }
}

#Preview {
    ContentView()
}
