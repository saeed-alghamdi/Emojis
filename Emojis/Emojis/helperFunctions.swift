//
//  helperFunctions.swift
//  Emojis
//
//  Created by RMP on 15/06/1448 AH.
//

import Foundation

func emojiString(from hexCodes: Substring) -> String {
    let scalars = hexCodes
        .split(separator: " ")
        .compactMap { UInt32($0, radix: 16) }
        .compactMap(Unicode.Scalar.init)

    return String(String.UnicodeScalarView(scalars))
}


func jsonReader() -> [String:String] {
    
    var emojis: [String: String] = [:]
    
    if let url = Bundle.main.url(forResource: "emojis", withExtension: "json") {
        
        do {
            
            let jsonInput = try JSONDecoder.Input(contentsOf: url)
            let json = try JSONSerialization.jsonObject(with: jsonInput)
            let emojisDict = json as! [String:NSDictionary]
    
            for dict in emojisDict {
                
                for values in dict.value {
                    
                    let stringKey = values.key as! String
                    
                    if stringKey == "en" {
                        
                        var stringValue = values.value as! String
                        stringValue.removeFirst() // Remove : from first
                        stringValue.removeLast() // Remove : from last
                        emojis[dict.key] = stringValue
                        
                    }
                }
                
            }
            
            
        } catch let error {
            
            fatalError(error.localizedDescription)
            
        }
        
    }
    
    return emojis
    
}

