//
//  ContentView.swift
//  LimeCore
//
//  Created by Souptik on 25/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "sparkles")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, limeCore!")
                .font(.title2)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

