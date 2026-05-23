//
//  ContentView.swift
//  clipman
//
//  Created by Amitash M S on 20/11/24.
//

import SwiftUI

struct ClipboardHistoryView: View {
    @StateObject private var clipboardManager = ClipboardManager()
    @State private var searchText = ""
    
    var filteredItems: [ClipboardItem] {
        searchText.isEmpty
            ? clipboardManager.clipboardItems
            : clipboardManager.clipboardItems.filter {
                $0.content.localizedCaseInsensitiveContains(searchText)
            }
    }
    
    var body: some View {
        VStack {
            TextField("Search clipboard history", text: $searchText)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            List {
                ForEach(filteredItems) { item in
                    HStack {
                        Text(item.content)
                            .lineLimit(2)
                            .onTapGesture {
                                clipboardManager.copyToClipboard(item)
                            }
                        
                        Spacer()
                        
                        Button(action: {
                            clipboardManager.copyToClipboard(item)
                        }) {
                            Image(systemName: "doc.on.clipboard")
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        Button(action: {
                            clipboardManager.deleteItem(item)
                        }) {
                            Image(systemName: "trash")
                                .foregroundColor(.red)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                    .padding()
                }
            }
            
            HStack {
                Button("Clear All") {
                    clipboardManager.clearAllItems()
                }
                .foregroundColor(.red)
            }
            .padding()
        }
    }
}

