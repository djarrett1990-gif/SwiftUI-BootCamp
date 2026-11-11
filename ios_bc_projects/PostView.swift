//
//  PostView.swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/4/26.
//

import Foundation
import SwiftUI




// Feed veiw

//Post Info
struct PostInfo: Identifiable {
    var id = UUID()
    var userName: String
    var userImage: String
    var postImage: String
    var likes: String
    var caption: String
    var date: String
}


struct ForEachPost: View{
    let Posts: [PostInfo] = [PostInfo(userName: "StudioGhibli", userImage: "StudioGh", postImage: "Ponyo", likes: "973,192",
                              caption: "Ponyo and Sosuke ", date: "Febuar 2nd"), PostInfo(userName: "StudioGhibli", userImage: "StudioGh", postImage: "Spirted Away", likes: "573,221", caption: "Chikiro ", date: "April 18th")]
                              
    var body: some View{
        ForEach(Posts){ PostInfo in
            Post(userName: PostInfo.userName, userImage: PostInfo.userImage, postImage: PostInfo.postImage, likes: PostInfo.likes, caption: PostInfo.caption, date: PostInfo.date)
        }
    }
}

struct PostView: View {
    var body: some View{
        ScrollView{
            VStack(spacing: 30){
                ForEachPost()
            }
        }
    }
}

struct PostView_Previews: PreviewProvider {
    static var previews: some View {
                PostView()
    }
}
