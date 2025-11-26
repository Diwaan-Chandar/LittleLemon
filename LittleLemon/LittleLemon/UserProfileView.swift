//
//  UserProfileView.swift
//  LittleLemon
//
//  Created by Diwaan Chandar C S on 18/11/25.
//

import Foundation
import SwiftUI

struct UserProfileView: View {
    @State var firstName: String = UserDefaults.standard.string(forKey: UserDefaultsKeys.firstName) ?? ""
    @State var lastName: String = UserDefaults.standard.string(forKey: UserDefaultsKeys.lastName) ?? ""
    @State var email: String = UserDefaults.standard.string(forKey: UserDefaultsKeys.email) ?? ""
    
    @Environment(\.presentationMode) var presentation

    var body: some View {
        VStack {
            Text("Personal information")
            Image("ProfileImagePlaceholder")
            Text(firstName)
            Text(lastName)
            Text(email)
            Button(action: {
                UserDefaults.standard.set(false, forKey: UserDefaultsKeys.isLoggedIn)
                presentation.wrappedValue.dismiss()
            }) {
                Label("Logout", systemImage: "")
            }
            Spacer()
        }
    }
}

