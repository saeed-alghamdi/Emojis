//
//  MainTabView.swift
//  Emojis
//
//  Created by RMP on 15/06/1448 AH.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            FirstView().tabItem {
                Label("Hex", systemImage: "minus.circle.fill")
            }
            SecondView().tabItem {
                Label("Json", systemImage: "plus.circle.fill")
            }
        }.tabViewStyle(.automatic)
    }
}

struct TestView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
    }
}
