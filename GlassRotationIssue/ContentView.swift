//
//  ContentView.swift
//  GlassRotationIssue
//
//  Created by juniperphoton on 10/1/25.
//

import SwiftUI

struct ContentView: View {
    @State private var rotation = 0.0
    @State private var useUIKitGlass = false
    
    var body: some View {
        NavigationStack {
            VStack {
                Group {
                    if useUIKitGlass {
                        Text("Hello, world!")
                            .padding()
                            .glassEffectUsingUIKit(shape: Capsule())
                    } else {
                        Text("Hello, world!")
                            .padding()
                            .glassEffect()
                    }
                }.rotationEffect(.degrees(rotation))
            }
            .padding()
            .toolbar {
                ToolbarItem {
                    Button("Rotate") { rotation += 90 }
                }
                ToolbarSpacer()
                ToolbarItem {
                    Toggle("Use UIKit Glass", isOn: $useUIKitGlass)
                }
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
