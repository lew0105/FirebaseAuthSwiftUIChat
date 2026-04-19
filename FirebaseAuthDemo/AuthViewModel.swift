//
//  AuthViewModel.swift
//  FirebaseAuthDemo
//
//  Created by user289249 on 4/18/26.
//

import Foundation
import FirebaseAuth
import Combine

class AuthViewModel: ObservableObject {
    @Published var user: User?
    @Published var errorMessage: String = ""

    init() {
        user = Auth.auth().currentUser
    }

    func signUp(email: String, password: String) {
        errorMessage = ""

        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                self.errorMessage = error.localizedDescription
            } else {
                self.user = result?.user
                print("User created:", result?.user.email ?? "")
            }
        }
    }

    func signIn(email: String, password: String) {
        errorMessage = ""

        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                self.errorMessage = error.localizedDescription
            } else {
                self.user = result?.user
                print("User signed in:", result?.user.email ?? "")
            }
        }
    }

    func signOut() {
        errorMessage = ""

        do {
            try Auth.auth().signOut()
            self.user = nil
            print("Signed out")
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
