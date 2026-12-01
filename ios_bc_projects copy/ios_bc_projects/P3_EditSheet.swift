//
//  P3_EditSheet.swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/6/26.
//

import Foundation
import SwiftUI

struct EditSheet: View {
    // TODO: Add title binding
    @Binding var title: String
    @Binding var selectedColor: Color
    
    var body: some View {
        VStack(spacing: 20) {
                // TODO: Add list.bullet.circle.fill icon and TextField
            Text("List Info")
                .font(.title2)
            
            Image(systemName: "list.bullet.circle.fill")
                .backgroundStyle(selectedColor)
                .font(.title)
            
            TextField("List Name", text: $title )
            
            ColorChooser(selectedColor: $selectedColor)

            Spacer()
        }
        .foregroundStyle(selectedColor)
        .padding()
    }
}

//Preview struct
struct EditSheet_Preview: PreviewProvider {
    static var previews: some View{
        @State var selectedColor: Color = .red
        @State var title: String = ""
        
        EditSheet(title: $title, selectedColor: $selectedColor)
            .preferredColorScheme(.dark)
    }
}
