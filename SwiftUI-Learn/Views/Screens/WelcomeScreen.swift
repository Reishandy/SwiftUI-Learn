//
//  WelcomePageView.swift
//  SwiftUI-Learn
//
//  Created by Muhammad Akbar Reishandy on 10/03/26.
//

import SwiftUI

struct WelcomeScreen: View {
    var body: some View {
        VStack {
            ZStack {
                RoundedRectangle(cornerRadius: 30)
                    .frame(width: 150, height: 150)
                    .foregroundStyle(.tint)
                    .opacity(0.25)
                    .brightness(-0.4)
                
                Image(systemName: "apple.terminal")
                    .font(.system(size: 70))
                    .foregroundStyle(.white)
            }
            
            Text("Welcome to My App")
                .font(.title)
                .fontWeight(.semibold)
                .padding(.top, 4)
                .foregroundStyle(.white)
            
            Text("Description Text")
                .font(.title2)
                .fontWeight(.medium)
                .foregroundStyle(.white)
        }
        .padding()
    }
}

#Preview {
    WelcomeScreen()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Gradient(colors: gradientColors))
}
