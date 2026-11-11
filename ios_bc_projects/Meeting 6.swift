//
//  Meeting 6.swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/9/26.
//

import Foundation
import SwiftUI
// Optionals can repersent both null and missing properites
//Optionals practice
struct Person{
    var id: Int
    var name: String
    var email: String?
}

struct profileInfo{
    var bio: String
    var website: String
}
struct Account{
    var id: Int
    var name: String
    var profile: profileInfo?
}

// Unwrapping optionals practice
struct Content1View: View {
    let userEmail: String? = nil  // Try nil to test
    
    var body: some View {
        VStack(spacing: 20) {
            Text("User Profile")
                .font(.title)
                .bold()
            
            // Use if-let to display email only if it exists
            if let unwrappeduserEmail = userEmail {
                Text(unwrappeduserEmail)
            } else {
                Text("No email provided")
            }
        }
        .padding()
    }
}

// Unwrapping optionals practice 2
struct Content2View: View {
    let username: String? = nil // Try changing to a real username

    var body: some View {
        Text(greeting())
            .font(.title)
            .padding()
    }

    func greeting() -> String {
        // Use guard-let to return a greeting if username is not nil
        guard let guardusername = username else{
            return "No username found"
            }
        return "Greetings and Saluations \(guardusername)"
    }
}

// Unwrapping optionals practice 3
struct Content3View: View {
    let unreadCount: Int? = nil // Try changing to a number like 5

    var body: some View {
        VStack(spacing: 20) {
            Text("Notifications")
                .font(.title)
                .bold()
            
            // If unreadCount is nil, default to 0 using
            Text("You have \(unreadCount ?? 0) unread messages")
        }
        .padding()
    }
}
