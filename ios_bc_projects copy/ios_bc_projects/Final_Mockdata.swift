//
//  Final_Mockdata.swift
//  ios_bc_projects
//
//  Created by De'Andre on 12/1/26.
//

import SwiftUI


var Great_White_Shark: MarineAnimal = MarineAnimal(
        id: 50873,
        name: "Carcharodon carcharias",
        preferredCommonName: "Great White Shark",
        wikipediaSummary: nil, // replace with sample text to test layout
        defaultPhoto: TaxonPhoto(
            mediumUrl: "https://amazonaws.com",
            squareUrl: "https://amazonaws.com")
        )


struct MockView: View{
    var body: some View{
        NavigationStack{
            AnimalDetailView(animal: Great_White_Shark)
        }
    }
}

struct Mock_Preview: PreviewProvider{
    static var previews: some View{
        MockView()
    }
}
