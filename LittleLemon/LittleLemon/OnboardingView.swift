//
//  OnboardingView.swift
//  LittleLemon
//
//  Created by Diwaan Chandar C S on 16/11/25.
//

import Foundation
import SwiftUI

enum UserDefaultsKeys {
    static let firstName = "firstName"
    static let lastName = "lastName"
    static let email = "email"
    static let isLoggedIn = "isLoggedIn"
}

struct OnboardingView: View {
    @State var firstName: String = UserDefaults.standard.string(forKey: UserDefaultsKeys.firstName) ?? ""
    @State var lastName: String = UserDefaults.standard.string(forKey: UserDefaultsKeys.lastName) ?? ""
    @State var email: String = UserDefaults.standard.string(forKey: UserDefaultsKeys.email) ?? ""
    
    @State var isLoggedIn = UserDefaults.standard.bool(forKey: UserDefaultsKeys.isLoggedIn)
    
    var body: some View {
        NavigationView {
            VStack {
                NavigationLink(destination: HomeView(), isActive: $isLoggedIn) {
                    EmptyView()
                }
                
                Label("Little Lemon", systemImage: "")
                    .font(.largeTitle)
                    .bold()
                    .padding(.bottom, 40)
                
                PaddedTextField(text: $firstName, placeholder: "First Name")
                    .padding(.bottom, 10)
                PaddedTextField(text: $lastName, placeholder: "Last Name")
                    .padding(.bottom, 10)
                PaddedTextField(text: $email, placeholder: "Email")
                    .padding(.bottom, 25)
                
                Button(action: {
                    isLoggedIn = true

                    UserDefaults.standard.set(firstName, forKey: UserDefaultsKeys.firstName)
                    UserDefaults.standard.set(lastName, forKey: UserDefaultsKeys.lastName)
                    UserDefaults.standard.set(email, forKey: UserDefaultsKeys.email)
                    UserDefaults.standard.set(isLoggedIn, forKey: UserDefaultsKeys.isLoggedIn)
                }) {
                    Text("Register")
                }
                .buttonStyle(.bordered)
                .disabled(firstName.isEmpty || lastName.isEmpty || email.isEmpty)
            }
            .padding(30)
            .onAppear {
                isLoggedIn = UserDefaults.standard.bool(forKey: UserDefaultsKeys.isLoggedIn)
            }
        }
    }
}

struct PaddedTextField: View {
    @Binding var text: String
    var placeholder: String
    var padding: CGFloat = 10
    var background: Color = Color.white
    var cornerRadius: CGFloat = 8
    var borderColor: Color = .black.opacity(0.8)
    var borderLineWidth: CGFloat = 1

    var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty {
                Text(placeholder)
                    .foregroundColor(.gray)
                    .padding(.horizontal, padding)
                    .frame(height: 36)
            }

            TextField("", text: $text)
                .padding(.horizontal, padding)
                .padding(.vertical, 8)
                .frame(height: 36)
        }
        .background(background)
        .cornerRadius(cornerRadius)
        .overlay(
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(borderColor, lineWidth: borderLineWidth)
        )
    }
}


#Preview {
    OnboardingView()
}
