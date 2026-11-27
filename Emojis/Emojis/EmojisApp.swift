//
//  EmojisApp.swift
//  Emojis
//
//  Created by RMP on 15/06/1448 AH.
//

import SwiftUI

@main
struct EmojisApp: App {
    init() {
        jsonReader()
    }
    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
    }
}
