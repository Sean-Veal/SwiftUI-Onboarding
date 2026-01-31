//
//  ContentView.swift
//  OnboardingTutorial
//
//  Created by Sean Veal on 1/30/26.
//

import SwiftUI

struct ContentView: View {
    @State private var showOnboarding: Bool = true
    var body: some View {
        NavigationStack {
            List {
                
            }
            .navigationTitle("Apple Games")
        }
        .sheet(isPresented: $showOnboarding) {
            AppleOnboardingView(
                tint: .red,
                title: "Welcome to Apple Games") {
                    /// YOUR APP ICON HERE
                    Image(systemName: "gamecontroller.fill")
                        .font(.system(size: 60))
                        .frame(width: 100, height: 100)
                        .foregroundStyle(.white)
                        .background(.red.gradient, in: .rect(cornerRadius: 25))
                        .frame(height: 180)
                } cards: {
                    /// Cards
                    AppleOnboardingCard(
                        symbol: "list.bullet",
                        title: "See What's New, Just for You",
                        subTitle: "Explore what's happening in your games and what to play next"
                    )
                    
                    AppleOnboardingCard(
                        symbol: "person.2",
                        title: "Play and Compete with Friends",
                        subTitle: "Challenge friends, see what they're playing, and play together."
                    )
                    
                    AppleOnboardingCard(
                        symbol: "square.stack",
                        title: "All Your Game in One Place",
                        subTitle: "Access your full game library from the App Store and Apple Arcade."
                    )
                } footer: {
                    /// YOUR FOOTER HERE
                    VStack(alignment: .leading, spacing: 6) {
                        Image(systemName: "person.3.fill")
                            .foregroundStyle(.red)
                        
                        Text("Your gameplay information, including what you play and your game activity, is used to improve Game Center.")
                            .font(.caption2)
                            .foregroundStyle(.gray)
                    }
                    .padding(.vertical, 10)
                } onContinue: {
//                    print("Close Sheet")
                    showOnboarding = false
                }

        }
    }
}

#Preview {
    ContentView()
}
