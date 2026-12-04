//
//  Final_Project.swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/30/26.
//

import SwiftUI
import Foundation


// INatural list codable
struct TaxaResponse: Codable{
    let results: [MarineAnimal]
}

// Individsual animal entries
struct MarineAnimal: Codable, Identifiable{
    let id: Int
    let name: String //scientific Name (ex. Carcharodon carcharias)
    let preferredCommonName: String? // common name (ex. Great white shark)
    let wikipediaSummary: String?
    let defaultPhoto: TaxonPhoto? //photo type
    
    // helper var to ensure clean consistent title display
    var displayName: String{
        preferredCommonName?.capitalized ?? name
    }
    // used to account for naming convetion, specificly snake case API
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case preferredCommonName = "preferred_common_name"
        case wikipediaSummary = "wikipedia_summary"
        case defaultPhoto = "default_photo"
    }
}

// codable struct for photos
struct TaxonPhoto: Codable{
    let mediumUrl: String?
    let squareUrl: String?
    
    // used to account for snake case format in API
    enum CodeingKeys: String, CodingKey{
        case mediumUrl = "medium_url"
        case squareUrl = "square_url"
    }
}


// Main View

struct Final_View: View{
    @State private var searchText = ""
    @State private var animals: [MarineAnimal] = []
    @State private var isLoading: Bool = false
    @State private var errorMessage: String?
    
    var body: some View {
        NavigationStack{
            ZStack{
                //background deep ocan image
                Image("deepOcean")
                    .containerRelativeFrame([.horizontal, .vertical])
                    .clipped()
                    .opacity(0.80)
                
                
                //Create loading bar view
                Group{
                    // while awating get call (loading) display text
                    if isLoading{
                        ProgressView("Searching Beastiary...")
                    } else if let errorMessage{
                        VStack(spacing: 8){
                            Image(systemName: "exclamationmark.triangle")
                                .font(.largeTitle)
                                .foregroundStyle(.primary)
                            Text("Search Failed")
                                .font(.headline)
                            Text(errorMessage)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.center)
                        }
                        .padding()
                        // if search was inconclusive
                    } else if animals.isEmpty {
                        VStack(spacing: 8) {
                            Image(systemName: "fish")
                                .font(.largeTitle)
                                .foregroundStyle(.primary)
                            Text("Marine Bestiary")
                                .font(.headline)
                            Text("Search by common or scientific name (ex. \"Orca\" or \"Manta birostris\")")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.center)
                        }
                        .padding()
                    } else {
                        // Successful search display navlink to AnimalDetailView and display AnimalRowView
                        List(animals) {animal in
                            NavigationLink(destination: AnimalDetailView(animal: animal)){
                                ScrollView{
                                    AnimalRowView(animal: animal)
                                }
                                
                            }
                            .listStyle(.plain)
                        }
                    }
                }
                .navigationTitle("Marine Index")
                .searchable(
                    text: $searchText,
                    placement: .navigationBarDrawer(displayMode: .always),
                    prompt: "Common or scientifc name..."
                )
                .onSubmit(of: .search){
                    Task {
                        // Get call request, once valid search is submitted/sent
                        await searchAnimals()
                    }
                }
            }
        }
        // Async Get request to iNaturalist (func)
    }
        func searchAnimals() async{
            let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !query.isEmpty else{return}
            
            // for loading display, until somthing returned, erro/result
            isLoading = true
            errorMessage = nil
            
            //Safely encode spaces and special characters in the search query
            guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
                  let url = URL(string: "https://api.inaturalist.org/v1/taxa?q= \(encodedQuery)&rank=species&per_page=15") else{
                errorMessage = "Invalid search query (ln 102)"
                isLoading = false
                return
            }
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                let decodedResponse = try JSONDecoder().decode(TaxaResponse.self, from: data)
                animals = decodedResponse.results
            } catch{
                errorMessage = "Could not load entries: \(error.localizedDescription)"
            }
            
            isLoading = false
        }
}

// Reusable row for each Search result
struct AnimalRowView: View {
    let animal: MarineAnimal
    
    var body: some View{
        HStack(spacing: 12){
            //image display
            AsyncImage(url: URL(string: animal.defaultPhoto?.squareUrl ?? "")) { image in
                image.resizable().scaledToFill()
            } placeholder: { // if no image is present, display waves place holder
                Image(systemName: "water.waves")
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.gray.opacity(0.15))
            }
            .frame(width: 56, height: 56)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            // Common and scientic name display
            VStack(alignment: .leading, spacing: 4) {
                Text(animal.displayName)
                    .font(.headline)
                Text(animal.name)
                    .font(.subheadline)
                    .italic()
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

// Destination Bestiary Entry Page
struct AnimalDetailView : View{
    let animal: MarineAnimal
    var body: some View{
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                //pulling and displaying photo data, placholder if missing
                if let urlString = animal.defaultPhoto?.mediumUrl, let url = URL(string: urlString){
                    AsyncImage(url: url) {image in
                        image.resizable().scaledToFit()
                    } placeholder: { // display if problem with pulling data, such a nil reutrn val
                        ProgressView()
                            .frame(maxWidth: .infinity, minHeight:  220 )
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                // Display name and common name display
                VStack(alignment: .leading, spacing: 4){
                    Text(animal.displayName)
                        .font(.largeTitle.bold())
                    Text(animal.name)
                        .font(.title3.italic())
                        .foregroundStyle(.secondary)
                }
                // thin line to seprate content
                Divider()
                
                Text("Overview")
                // uses the custom cleanHTMl func to put the wiki link into the
                Text(cleanHTML(from: animal.wikipediaSummary) ?? "No enscylopedia summary availible for this speices at the momment")
                    .font(.body)
            }
            .padding()
        }
        //title this page
        .navigationTitle(animal.displayName)
        //.navigationBarTitleDisplayMode(.inline)
    }
    // Strips basic <b> and <i> tags reutrned by iNaturalist's wiki summaries
    func cleanHTML(from text: String?) -> String? {
        guard let text else {return nil}
        //replaces the specified string
        return text.replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
    }
}
struct Final_Preview: PreviewProvider{
    static var previews: some View{
        Final_View()
    }
}
