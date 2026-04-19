//
//  HomeView.swift
//  FirebaseAuthDemo
//
//  Created by user289249 on 4/19/26.
//

import SwiftUI
import FirebaseAuth

struct HomeView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        VStack(spacing: 20) {
            Text("Home")
                .font(.largeTitle)
                .bold()

            Text("You are logged in.")
                .font(.headline)

            if let email = authViewModel.user?.email {
                Text("Logged in as: \(email)")
                    .multilineTextAlignment(.center)
            }

            Button("Logout") {
                authViewModel.signOut()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    HomeView()
        .environmentObject(AuthViewModel())
}
