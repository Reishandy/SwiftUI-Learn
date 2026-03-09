//
//  MainPAge.swift
//  SwiftUI-Learn
//
//  Created by Muhammad Akbar Reishandy on 10/03/26.
//

import SwiftUI

struct FirstScreen: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            
            Text("Hello, I'm Rei!")
                .padding(10)
                .background(Color.accentColor, in: RoundedRectangle(cornerRadius: 8))
            
            Text("And this will be my first SwiftUI app!")
        }
        .padding()
        .foregroundStyle(.white)
        
        HStack {
            Forecast(
                day: "Mon",
                isRainy: false,
                high: 70,
                low: 50
            )
            
            Forecast(
                day: "Tue",
                isRainy: true,
                high: 60,
                low: 40
            )
            
            Forecast(
                day: "Wed",
                isRainy: false,
                high: 82,
                low: 55
            )
        }
    }
}

struct Forecast: View {
    let day: String
    let isRainy: Bool
    let high: Int
    let low: Int
    
    var iconName: String { isRainy ? "cloud.drizzle.fill" : "sun.max.fill" }
    var iconColor: Color { isRainy ? Color.blue : Color.yellow }
    var isTempHigh: Bool { high > 80 }
    
    var body: some View {
        VStack {
            Text(day)
                .font(.headline)
            Image(systemName: iconName)
                .foregroundStyle(iconColor)
                .padding(2)
                .font(.largeTitle)
            Text("High: \(high)")
                .fontWeight(.semibold)
                .foregroundStyle(isTempHigh ? .red : .white)
            Text("Low: \(low)")
                .fontWeight(.medium)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    FirstScreen()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Gradient(colors: gradientColors))
}
