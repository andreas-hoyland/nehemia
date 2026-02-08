//
//  VerseListView.swift
//  Nehemia
//
//  Created by Andreas Høyland on 26/01/2026.
//

import Foundation
import SwiftUI

struct VerseListView: View {
    
    let verses: [Verse]
    
    
    var body: some View {
        List(verses) { verse in
            VerseView(verse: verse).listRowSeparator(.hidden, edges: .bottom)
        }
    }
}

#Preview {
    VerseListView(verses: Verse.examples())
}

