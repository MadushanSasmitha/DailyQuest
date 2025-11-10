// AuthViewModel.swift
// DailyQuest

import Foundation
import Combine

final class AuthViewModel: ObservableObject {
    @Published var isAuthenticated: Bool = false
    @Published var hasCompletedOnboarding: Bool = false

    @Published var email: String = ""
    @Published var password: String = ""
    @Published var authError: String? = nil

    private let defaults = UserDefaults.standard
    private let onboardingKey = "hasCompletedOnboarding"
    private let signedInEmailKey = "signedInEmail"

    init() {
        hasCompletedOnboarding = defaults.bool(forKey: onboardingKey)
        if let current = defaults.string(forKey: signedInEmailKey), !current.isEmpty {
            isAuthenticated = true
            email = current
        }
    }

    func completeOnboarding() {
        hasCompletedOnboarding = true
        defaults.set(true, forKey: onboardingKey)
    }

    func signUp() {
        authError = nil
        guard validateEmail(email), !password.isEmpty else {
            authError = "Enter a valid email and password"
            return
        }
        let saved = KeychainHelper.savePassword(password, for: email)
        if saved {
            defaults.set(email, forKey: signedInEmailKey)
            isAuthenticated = true
        } else {
            authError = "Failed to create account"
        }
    }

    func signIn() {
        authError = nil
        guard validateEmail(email), !password.isEmpty else {
            authError = "Enter a valid email and password"
            return
        }
        guard let stored = KeychainHelper.loadPassword(for: email) else {
            authError = "Account not found"
            return
        }
        if stored == password {
            defaults.set(email, forKey: signedInEmailKey)
            isAuthenticated = true
        } else {
            authError = "Incorrect password"
        }
    }

    func signOut() {
        defaults.removeObject(forKey: signedInEmailKey)
        isAuthenticated = false
        password = ""
    }

    func deleteAccount() {
        KeychainHelper.deletePassword(for: email)
        signOut()
    }

    private func validateEmail(_ str: String) -> Bool {
        return str.contains("@") && str.contains(".") && str.count >= 5
    }
}
