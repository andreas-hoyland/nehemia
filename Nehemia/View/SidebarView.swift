//
//  SidebarView.swift
//  Nehemia
//
//  Created by Andreas Høyland on 26/01/2026.
//

import SwiftUI

struct SidebarView: View {
    
    @State var selection: String? = nil
    
    var body: some View {
        List(selection: $selection) {
            Section("Bibelen") {
                Label("Les bibelen", systemImage: "book")
                    .tag(String("read"))
            }
            
            Section("Privat") {
                Label("Notater", systemImage: "folder").tag(String("notes"))
                Label("Bokmerker", systemImage: "bookmark").tag(String("bookmarks"))
                Label("Markeringer",systemImage:"highlighter").tag(String("markings"))
                Label("Tags", systemImage: "tag").tag(String("tags"))
            }
            Section("Ressurser") {
                Label("Bibelverket", systemImage: "books.vertical")
                Label("Fjellhaug (2025/2026)", systemImage: "books.vertical")
                Label("Norsk Bibelleksikon", systemImage: "books.vertical")
            }
        }
            .listStyle(.sidebar)
            .scrollContentBackground(.visible)
            .background(sidebarBackground)
    }

    private var sidebarBackground: Color {
        Color(nsColor: .windowBackgroundColor)
    }
    

}

#Preview {
    SidebarView()
}
