//
//  Project 1 .swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/4/26.
//

import Foundation
import SwiftUI

struct P1ContentView: View {
 
    @State private var progress: Double = 0
 
    var body: some View {
        VStack(alignment: .leading){
 
            //TOP display
            HStack {
                Image(systemName:"chevron.down") //Drop Down arrow SF symbol
 
                Spacer()
 
                Text("The Fall Off")
                Spacer()
                Image(systemName: "ellipsis")
            }
 
            Spacer()
 
            // Song Name and artist and heart button + Album Cover
            VStack(alignment: .leading, spacing: 4) {
                // Album Cover display
                Image("TheFallOff")
                    .resizable()
                    .scaledToFit()
                HStack {
                    Text("Bombs In the Veil/Hit the Gas")
                        .font(.title2)
                        .bold()
 
                    Spacer()
 
                    //Like button display
                    Image(systemName: "heart")
                        .foregroundStyle(Color.red)
                }
 
                Text("J.Cole")
                    .font(.footnote)
            // Music progess bar
                Slider(value: $progress, in: (0.00...4.06), step: 0.01)
                               Text("\(progress, specifier: "%if")      0.00            4:06")
                                   .font(.caption)
                                   .foregroundStyle(Color.secondary)
            }
 
            Spacer()
        }
        // Horizantal buttons (shuffle-rewind)
        HStack(spacing: 5) {
            Image(systemName: "shuffle")
                .foregroundStyle(Color.green)
                .font(.title2)
 
            Spacer()
 
            Image(systemName: "backward")
                .font(.title)
 
            Image(systemName: "play")
                .font(.title)
                .padding()
 
            Image(systemName: "forward")
                .font(.title)
 
            Spacer()
 
            Image(systemName: "goforward")
                .font(.title2)
        }
 
        Spacer()
 
        // Bottom horizontal buttons (smaller)
        HStack(spacing: 150) {
            Image(systemName: "speaker")
                .font(.footnote)
 
 
            Image(systemName: "square.and.arrow.up")
                .font(.footnote)
 
 
            Image(systemName: "line.3.horizontal")
                .font(.footnote)
        }
    }
}

//struct ContentView_Previews: PreviewProvider {
  //  static var previews: some View {
   //     P1ContentView()
   // }
//}

