//
//  ContentView.swift
//  Nehemia
//
//  Created by Andreas Høyland on 23/01/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var columnVisibility: NavigationSplitViewVisibility = .all
    @State private var isInspectorPresented = false
    
    var body: some View {
        NavigationSplitView(columnVisibility: $columnVisibility) {
            SidebarView()
                .navigationSplitViewColumnWidth(min: 220, ideal: 260, max: 320)
        } content: {
            ContentListView(toggleSidebar: toggleSidebar)
                .navigationSplitViewColumnWidth(min: 260, ideal: 320, max: .infinity)
        } detail: {
            DetailView()
                .navigationSplitViewColumnWidth(min: 320, ideal: 640, max: .infinity)
        }
        .inspector(isPresented: $isInspectorPresented) {
            InspectorView()
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(action: { isInspectorPresented.toggle() }) {
                    Image(systemName: "sidebar.right")
                }
            }
        }
    }

    private func toggleSidebar() {
        if columnVisibility == .all {
            columnVisibility = .doubleColumn
        } else {
            columnVisibility = .all
        }
    }
}

private struct ContentListView: View {
    let toggleSidebar: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            ColumnToolbar(
                leading: HStack(){
                    linineButton
                    newlineButton
                    },
                trailing: linineButton)
                .frame(minHeight: 32)
            Divider()

            VerseListView(verses: Verse.examples())
            //ChapterView(verses: Verse.examples())
        

        }
    }

    private var linineButton: some View {
        Button(action: {}) {
            Image(systemName: "list.dash")
        }.tag(String("newline"))
            .buttonStyle(.plain)
    }
    
    private var newlineButton: some View {
        Button(action: {}) {
            Image(systemName: "text.alignleft")
        }.tag(String("inline"))
        .buttonStyle(.plain)
    }

    private var contentBackground: Color {
        Color(nsColor: .textBackgroundColor)
    }
}

private struct DetailView: View {

    var body: some View {
        VStack(spacing: 0) {
            ColumnToolbar(leading: EmptyView(), trailing: dummyButton)
                .frame(minHeight: 32)
            Divider()
            ScrollView { }
                .background(detailBackground)
        }
    }

    private var dummyButton: some View {
        Button(action: { }) {
            Image(systemName: "plus.square.on.square")
        }
        .buttonStyle(.plain)
    }

    private var detailBackground: Color {
        Color(nsColor: .textBackgroundColor)
    }
}

private struct InspectorView: View {
    var body: some View {
        VStack {
            
        }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)

                
            
    }
}

private struct ColumnToolbar<Leading: View, Trailing: View>: View {
    let leading: Leading
    let trailing: Trailing

    var body: some View {
        HStack(spacing: 12) {
            leading
            Spacer()
            trailing
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
    }
}

#Preview {
    ContentView()
}
