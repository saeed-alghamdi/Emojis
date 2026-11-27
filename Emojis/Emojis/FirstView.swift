//
//  ContentView.swift
//  Emojis
//
//  Created by RMP on 15/06/1448 AH.
//

import SwiftUI


struct FirstView: View {
    
    let columns = [GridItem(), GridItem(), GridItem(), GridItem()]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns) {
                ForEach(0x00000...0xfffff, id: \.self) { value in
                    //Text(String(format: "%x", value))
                    if emoji(value).contains(" ") {
                        Text("EMPTY")
                    } else {
                        Text(emoji(value))
                            .font(.title)
                    }
                    
                }
            }
            
        }
        
    }
    
    private func emoji(_ value: Int) -> String {
        guard let scalar = UnicodeScalar(value) else { return "?" }
        return String(Character(scalar))
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        FirstView()
    }
}

