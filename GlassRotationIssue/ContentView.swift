//
//  ContentView.swift
//  GlassRotationIssue
//
//  Created by juniperphoton on 10/1/25.
//

import SwiftUI

struct ContentView: View {
    @State private var rotation = 0.0
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Hello, world!")
                    .padding()
                    .background {
                        GlassUIViewRepresentable(shape: Capsule(), regular: false)
                    }
                    .rotationEffect(.degrees(rotation))
            }
            .padding()
            .toolbar {
                Button("Rotate") { rotation += 90 }
            }
            .animation(.default.speed(1), value: rotation)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                Image(.sample)
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
            }
        }
    }
}

#Preview {
    ContentView()
}
