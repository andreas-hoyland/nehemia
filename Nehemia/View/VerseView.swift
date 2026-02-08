//
//  File.swift
//  Nehemia
//
//  Created by Andreas Høyland on 26/01/2026.
//

import SwiftUI

struct VerseView: View {
    var verse: Verse
    
    var body: some View {
        HStack {
            Text("\(verse.chapter):\(verse.number)")
                .font(.system(size: 10, design: .monospaced))
                .frame(minWidth: 26)
            Text(verse.text)
                .font(.system(size: 12))
        }
    }
}


#Preview {
    VerseView(verse: Verse.example())
}

