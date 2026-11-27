//
//  SecondView.swift
//  Emojis
//
//  Created by RMP on 15/06/1448 AH.
//

import SwiftUI

struct SecondView: View {
    
    let columns = [GridItem(), GridItem(), GridItem(), GridItem(), GridItem()]
    
    @State var searchText: String = ""
    
    var searchEmojis: [String] {
        
        if searchText.isEmpty {
            
            return jsonReader().keys.sorted()
            
        } else {
            
            let elements = jsonReader().filter { element in
                element.value.localizedStandardContains(searchText)
            }
            
            return elements.keys.sorted()
            
        }
    }
    
    var body: some View {
        
        NavigationView {
            
            ScrollView {
                
                LazyVGrid(columns: columns, spacing: 0) {
                    
                    ForEach(searchEmojis, id: \.self) { index in
                        
                        Text(index).font(.largeTitle).padding()
                        
                    }
                    
                }
            }
            
        }.searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search For Emoji")
    }
    
}


struct SecondView_Previews: PreviewProvider {
    static var previews: some View {
        SecondView()
    }
}
