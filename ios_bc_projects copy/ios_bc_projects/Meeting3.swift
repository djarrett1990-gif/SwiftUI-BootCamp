//
//  Meeting3.swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/5/26.
//

import Foundation
import SwiftUI

// @State practice 1

struct StateEX1: View {
    @State var count = 0

    var body: some View {
        VStack(spacing: 20) {
            Text("\(count)")
            HStack(spacing: 50) {
                Button("-") {
                    // Add correct action
                    count-=1
                }
                Button("+") {
                    // Add correct action
                    count+=1
                }
            }
        }
        .font(.largeTitle)
    }
}
// @State practice 2
struct StateEX2: View {
    // TODO: Add Bool @State var here
    @State var bool: Bool
    var body: some View {
        ZStack {
            // TODO: Change background color based on state
            Color(bool ? .blue: .red)
                .ignoresSafeArea()
            
            VStack {
                Button("Change Color") {
                    // TODO: Toggle the color state
                    bool.toggle()
                }
                .padding()
                .background(Color.yellow)
                .foregroundColor(.black)
                .clipShape(Capsule())
            }
        }
    }
}
// @Binding Practice 1
struct BindingEX1: View {
    // TODO: Add missing properties here
    @State var name: String = ""
    @State var isDarkMode: Bool = false
    var body: some View {
        Form {
            Section("Profile") {
                TextField("Enter your name", text: $name)
            }
            Section("Preferences") {
                Toggle("Dark Mode", isOn: $isDarkMode)
            }
        }
    }
}
//@Binding practice 2
struct BindingEX2: View {
    @State private var isOn = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("The switch is \(isOn ? "ON" : "OFF")")
                .font(.title)
            
            // TODO: Pass a binding to the child view
            ChildToggleView(isOn: $isOn)
        }
        .padding()
    }
}

struct ChildToggleView: View {
    // TODO: Receive a binding from the parent
    @Binding var isOn: Bool
    var body: some View {
        Toggle("Toggle me!", isOn: $isOn)
            .padding()
    }
}

// Courtey Demo
    
struct CounteyView: View {
    // TODO: Track current occupancy state
    // TODO: Track max occupancy state
    @State var people: Int = 0
    @State var maximum: Int = 10
    var body: some View {
        NavigationStack {
            ZStack{
                Color.red.ignoresSafeArea()
                Color.blue.ignoresSafeArea()
                    .opacity(Double(people)/Double(maximum))
                VStack{
                    HStack{
                        Text("\(people) people")
                        
                        Spacer()
                        
                        NavigationLink {
                            SettingsView(maximum: $maximum)
                        } label: {
                            Image(systemName: "gear")
                        }
                    }
                    .font(.title2)
                    .padding()
                    
                    Spacer()
                    
                    HStack{
                        Button(){
                            if people != 0{
                                people-=1
                            }
                        }label: {
                            Image(systemName: "minus")
                        }
                        
                        Spacer()
                        
                        Button{
                            if maximum > people{
                                people+=1
                            }
                        }label: {
                            Image(systemName: "plus")
                        }
                    }
                    .font(.title)
                    .padding()
                }
            }
        }
    }
}


struct SettingsView: View {
    // TODO: Get and set occupancy state
    @Binding var maximum: Int
    var body: some View {
        // TODO: Add Stepper
        VStack{
            Stepper("Maximum Occupency: \(maximum)", value: $maximum)
            
            Spacer()
        }
        .font(.title2)
        .padding()
    }
}
//Preview struct
struct Meeting3_Preview: PreviewProvider {
    static var previews: some View{
        CounteyView()
    }
}
