//
//  project4_Trivvey.swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/29/26.
//

import SwiftUI

struct problem: Codable{
    var question: String
    var A: String
    var B: String
    var C: String
    var D: String
    var answer: String
}

struct QuestionView: View{
    let item: problem // recives a single problem out of the list
    // Varible for the question choice iterations
    @State private var selectedOption: String? = nil
    @State private var isCorrect: Bool? = nil
    
    var options: [(letter: String, text: String)]{
        [("A", item.A),
         ("B", item.B),
         ("C", item.C),
         ("D", item.D)
        ]
    }
    var body: some View{
        VStack(alignment: .leading, spacing:20){
            //
            
            // 1. Display the question text
            Text(item.question)
                .font(.title2)
                .bold()
            
            // 2. Iterate through questions A,B,C, D
            ForEach(options, id: \.letter){option in
                Button{
                    selectedOption = option.letter
                    // checks if current answer choice (Ex.A) matches answer text
                    isCorrect = (option.letter == item.answer)
                } label:{
                    HStack{
                        Text("\(option.letter)")
                            .bold()
                        Text(option.text)
                        
                        Spacer()
                        
                    }
                    .padding()
                    .background(buttonColor(for: option.letter))
                    .foregroundColor(.primary)
                    .cornerRadius(10)
                }
            }
            // 3. Feedback message after picking an answer (correct or incorrect)
            if let isCorrect = isCorrect{
                Text(isCorrect ? "Correct" : "Incorrect" )
                    .font(.headline)
                    .foregroundColor(isCorrect ? .green : .red)
            }
            
            Spacer()
            
        }
        .padding()
        .navigationTitle("Question")
    }
    // Helper to highlight the selected button
    func buttonColor(for letter:String) -> Color{
        guard selectedOption == letter else{
            return Color.gray.opacity(0.15)
        }
        return (isCorrect == true) ? Color.green.opacity(0.3) : Color.red.opacity(0.3)
    }
}

struct Trivvey: View {
        // store questions
    @State private var questions: [problem] = []
    var body: some View {
        NavigationStack {
            List {
                // Add NavigationLink to QuestionView for each question
                ForEach(questions, id: \.question){ problem in
                    NavigationLink(destination: QuestionView(item: problem)){
                        Text(problem.question)
                    }
                }
            }
            // Add navigationTitle
            .navigationTitle("Trivvey")
            // Add shuffle button in toolbar
            .toolbar{
                Button("Shuffle"){
                    questions.shuffle()
                }
                
            }
        }
        .onAppear {
            let url: URL = Bundle.main.url(forResource: "questions", withExtension: "json")!
            let data = try! Data(contentsOf: url)
            // decode the questions
            if let decodedQuestions = try? JSONDecoder().decode([problem].self, from: data){
                questions = decodedQuestions
            }
            
        }
    }
}

struct Trivvey_Preview: PreviewProvider {
    static var previews: some View{
        Trivvey()
    }
}
