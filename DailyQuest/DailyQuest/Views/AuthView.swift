// AuthView.swift
// DailyQuest

import SwiftUI

struct AuthView: View {
    @EnvironmentObject var auth: AuthViewModel

    @State private var isSignUp = false

    var body: some View {
        VStack(spacing: 16) {
            Text(isSignUp ? "Create Account" : "Sign In")
                .font(.title.bold())
                .padding(.top)

            VStack(spacing: 12) {
                TextField("Email", text: $auth.email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                SecureField("Password", text: $auth.password)
                    .textContentType(.password)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .padding(.horizontal)

            if let error = auth.authError {
                Text(error)
                    .foregroundColor(.red)
                    .font(.footnote)
            }

            Button(action: { isSignUp ? auth.signUp() : auth.signIn() }) {
                Text(isSignUp ? "Sign Up" : "Sign In")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.accentColor)
                    .foregroundColor(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding(.horizontal)

            Button(action: { withAnimation { isSignUp.toggle() } }) {
                Text(isSignUp ? "Have an account? Sign In" : "New here? Create Account")
                    .font(.footnote)
            }
            .padding(.bottom)

            Spacer()
        }
    }
}
