//
//  Meeting7.swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/10/26.
//

import Foundation
import SwiftUI

struct Meeting7: View {
    @State var words: [String]? = nil
    
    var body: some View {
        List {
            Button("Refresh words") {
                // Add a Task to call getWords()
                Task{
                    await getWords()
                }
            }
        }
        Section {
            if let words = words {
                ForEach(words, id: \.self) { word in
                    Text(word)
                        .font(.title2)
                }
            }
        }
    }
    
    
    private func getWords() async {
        do {
            let result = try await WordService.fetchWords()
            words = result
        } catch {
            print(error.localizedDescription)
        }
    }
}

class WordService {
    static func fetchWords() async throws -> [String] {
        // Use URLSession and JSONDecoder to make a GET request
        let url = URL(string: "https://random-word-api.herokuapp.com/word?number=10")!
        let (data, _) = try await URLSession.shared.data(from: url)
        var result = try JSONDecoder().decode([String].self, from: data)
        
        return result
    }
}

struct Meeting7_Preview: PreviewProvider{
    static var previews: some View{
        Meeting7()
    }
}
