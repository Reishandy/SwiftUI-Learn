//
//  PickAPalScreen.swift
//  SwiftUI-Learn
//
//  Created by Muhammad Akbar Reishandy on 10/03/26.
//

import SwiftUI

struct PickAPalScreen: View {
    @State private var names: [String] = [
        "Elisha", "Andre", "Jasmine", "Po-Chun",
    ]
    @State private var nameToAdd: String = ""
    @State private var pickedName: String = ""
    @State private var shouldRemovePickedName: Bool = false

    var body: some View {
        VStack {
            VStack(spacing: 8) {
                Image(systemName: "person.3.sequence.fill")
                    .foregroundStyle(.tint)
                    .symbolRenderingMode(.hierarchical)
                
                Text("Pick-a-Pal")
                
                Text(pickedName.isEmpty ? " " : pickedName)
                    .font(.title2)
                    .bold()
                    .foregroundStyle(.tint)
            }
            .font(.title)
            .bold()
            .padding()
            .frame(maxWidth: .infinity)
            .glassEffect(in: RoundedRectangle(cornerRadius: 12))

            List {
                ForEach(names, id: \.description) { name in
                    Text(name)
                }
            }
            .scrollContentBackground(.hidden)

            HStack {
                TextField("Add Name", text: $nameToAdd)
                    .onSubmit {
                        if nameToAdd.isEmpty {
                            names.append(nameToAdd)
                            nameToAdd = ""
                        }
                    }
                    .padding()
                    .glassEffect(in: RoundedRectangle(cornerRadius: 12))
                
                Button(action: {
                    if !nameToAdd.isEmpty {
                        names.append(nameToAdd)
                        nameToAdd = ""
                    }
                }) {
                    Text("Add")
                        .frame(maxWidth: 80, maxHeight: 40)
                }
                .padding()
                .buttonStyle(.glassProminent)
                .buttonBorderShape(.roundedRectangle(radius: 12))
                .disabled(nameToAdd.isEmpty)
            }

            Toggle("Remove when picked", isOn: $shouldRemovePickedName)
                .padding()
                .glassEffect(in: RoundedRectangle(cornerRadius: 12))

            Button(action: {
                if let randomName = names.randomElement() {
                    pickedName = randomName

                    if shouldRemovePickedName {
                        names.removeAll { name in
                            (name == randomName)
                        }
                    }
                } else {
                    pickedName = ""
                }
            }) {
                Text("Pick a random name")
                    .frame(maxWidth: .infinity)
            }
            .frame(maxWidth: .infinity)
            .buttonStyle(.glass)
            .buttonBorderShape(.roundedRectangle(radius: 12))
        }
        .padding()
        .padding(.bottom, 32)
    }
}

#Preview {
    PickAPalScreen()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Gradient(colors: gradientColors))
}
