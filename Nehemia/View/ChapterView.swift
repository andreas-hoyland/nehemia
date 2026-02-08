//
//  ChapterView.swift
//  Nehemia
//
//  Created by Andreas Høyland on 26/01/2026.
//

import Foundation
import SwiftUI

struct ChapterView: View {
    let verses: [Verse]
    
    var body: some View {
        ScrollView {
            chapterText
                .padding()
        }                .background(Color(.textBackgroundColor))

    }
    private var chapterText: Text {
        verses.reduce(Text("")) { partial, verse in
            partial
            + Text("\(verse.number) ")
                .font(.caption)
                .bold()
                .baselineOffset(4)
            + Text(verse.text + " ")
        }
    }
}

#Preview {
    ChapterView(verses: Verse.examples())
}
