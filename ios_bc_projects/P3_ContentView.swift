//
//  P3_ContentView.swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/6/26.
//

import Foundation
import SwiftUI

struct Project3_View: View {
    @State private var isEditing: Bool = false
    // TODO: Add an @State property to hold a RemindersPage struct
    @State private var page: RemindersPage = RemindersPage(title: "", items: [Reminder(title: "")] , color: .yellow )
    
    var body: some View {
        VStack {
            // TODO: Add header view
            HStack(spacing:25){
                Spacer()
                TextField("List Name", text: $page.title)
                    .font(.title)
                
                Spacer()
                
                Button{
                    isEditing.toggle()
                }label:{
                    Image(systemName: "info.circle")
                        .foregroundStyle(page.color)
                        .font(.footnote)
                        .padding()
                
                }
            }
            
            List {
                // TODO: Loop through the page's reminders using ForEach
                ForEach($page.items) { $Reminder in
                    // TODO: Display each reminder row
                    HStack(spacing:5){
            
                        Button{
                            Reminder.isCompleted.toggle()
                        }label:{
                            Image(systemName: Reminder.isCompleted ? "circle.fill" : "circle")
                                .resizable()
                                .frame(width: 30, height: 30)
                                .foregroundStyle(page.color)
                        }
                        
                        TextField("Enter task",text: $Reminder.title)
                            .font(.title2)
                            .foregroundStyle(Reminder.isCompleted ? .secondary : .primary )
                    }
                    .padding()
                }
                .onDelete { indexSet in
                    page.items.remove(atOffsets: indexSet)
                }
            }
            .listStyle(.plain)
            
            // TODO: Add footer view
            HStack{
                Spacer()
                Button{
                    page.items.append(Reminder(title: ""))
                }label:{
                    Image(systemName: "plus.circle.fill")
                        .backgroundStyle(page.color )
                        .padding()
                }
            }
        }
        .sheet(isPresented: $isEditing) {
            // TODO: Add remaining binding
            EditSheet(title: $page.title, selectedColor: $page.color)
        }
    }
}

struct Project3_Preview: PreviewProvider {
    static var previews: some View{
        Project3_View()
    }
}
