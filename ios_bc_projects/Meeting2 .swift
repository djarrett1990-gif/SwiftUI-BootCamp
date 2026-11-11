//
//  Project 2 .swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/4/26.
//

import Foundation
import SwiftUI

// Struct Creation Practices
struct Book {
    var title: String
    var author: String
    var pages: Int
}

let book1: Book = Book(title: "Dracula", author: "R.F Stein", pages: 312)
let book2: Book = Book(title: "The Cat In the Hat", author: "Dr.Seus", pages: 27)

struct Song {
    var title: String
    var artist: String
    var duration: Double
    
    func description() -> String {
        return "The song: \(title) by \(artist) is \(duration) long"
    }
}
//subview practice
struct NameIcon: View {
    var name: String
    var age: Int
    
    var body: some View{
        VStack(spacing: 20) {
            VStack {
                Text("\(name)")
                    .font(.headline)
                Text("Age:\(age)")
                    .font(.subheadline)
            }
            .padding()
            .background(.blue.opacity(0.2))
            .cornerRadius(10)
            
        }
    }
}

//Moive description (2nd subview practice)
struct MovieInfo: View {
    var title: String
    var director: String
    var releaseYr: Int
    
    var body: some View{
        VStack(spacing: 20){
            VStack{
                Text("\(title)")
                    .font(.headline)
                Text("Directed by \(director)")
                    .font(.subheadline)
                Text("Released in \(releaseYr)")
                    .font(.caption)
            }
                .padding()
                .background(.green.opacity(0.2))
                .cornerRadius(10)
        }
    }
}
// For Each practice
struct ForEachColor: View {
    let colors: [String] = ["Red","Green","Blue","Purple" ]
    
    var body: some View{
        ForEach(colors, id: \.self) { name in
            Text("\(name)")
                .font(.title2)
        }
    }
}

// For Each practice 2
struct Profile: Identifiable {
    var id = UUID()
    var name: String
    var age: Int
}

struct ForEachNameIcon: View{
    let profiles: [Profile] = [Profile(name: "Thing1", age: 1), Profile(name: "Thing2", age: 2), Profile(name: "Thing74", age: 74)]
     var body: some View{
         ForEach(profiles){ profile in
             NameIcon(name: profile.name, age: profile.age)
         }
    }
}


//********************
// Remake Instagram Post
//********************

//Username and account image
struct User: View{
    var userName: String
    var userImage: String
    
    var body: some View{
        HStack(spacing: 8){
            Image("\(userImage)")
                .frame(width: 30, height: 30)
                .clipShape(.circle)
            
            Text("\(userName)")
                .font(.subheadline)
                .bold()
            
            Spacer()
            
            Image(systemName: "ellipsis")
        }
    }
}

// main image with like, comment, share, save buttons
struct PostImage: View{
    var postImage: String
    var body: some View{
        VStack{
            Image("\(postImage)")
                .resizable()
                .scaledToFit()
                        
            HStack(spacing: 16) {
                Image(systemName: "heart")
                    .foregroundStyle(.primary)
                
                Image(systemName: "message")
                
                Image(systemName: "paperplane")
                    .foregroundStyle(.primary)

                Spacer()
                
                Image(systemName: "bookmark.fill")
                    .foregroundStyle(.primary)
            }
        }
    }
}
// likes, caption, date info
struct Caption: View{
    var likes: String
    var caption: String
    var date: String
    
    var body: some View{
        VStack(alignment: .leading){
            Text("\(likes) likes")
                .font(.footnote)
                .fontWeight(.semibold)
            Text("\(caption)")
                .font(.footnote)
            Text("\(date)")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        
    }
}
// VIEW STRUCT
struct Post: View {
    var userName: String
    var userImage: String
    var postImage: String
    var likes: String
    var caption: String
    var date: String
    
    var body: some View{
        VStack(alignment: .leading){
            
            User(userName: userName, userImage: userImage)
            PostImage(postImage: postImage)
            Caption(likes: likes, caption: caption, date: date)
            
        }
    }
}


struct P2ContentView: View {
    var body: some View{
        Post(userName: "StudioGhibli", userImage: "StudioGh", postImage: "Ponyo", likes: "973,192", caption: "Ponyo and Sosuke ", date: "Febuar 2nd")

    }
}

        // Display view struct
struct AContentView_Previews: PreviewProvider {
    static var previews: some View {
        P2ContentView()
    }
}
