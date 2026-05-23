//
//  ClipboardManager.swift
//  clipman
//
//  Created by Amitash M S on 20/11/24.
//

import Foundation
import AppKit
import HotKey

struct ClipboardItem: Identifiable, Hashable {
    let id = UUID()
    let content: String
    let timestamp: Date
}

class ClipboardManager: ObservableObject {
    @Published var clipboardItems: [ClipboardItem] = []
    private var lastClipboardContent: String = ""
    private var timer: Timer?
    private let maxItems = 50
    
    init() {
        startMonitoring()
    }
    
    private func startMonitoring() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.checkClipboard()
        }
    }
    
    private func checkClipboard() {
        guard let pasteboard = NSPasteboard.general.string(forType: .string) else { return }
        
        // Avoid duplicates and empty strings
        guard !pasteboard.isEmpty, pasteboard != self.lastClipboardContent else { return }
        
        self.lastClipboardContent = pasteboard
        
        let newItem = ClipboardItem(content: pasteboard, timestamp: Date())
        
        // Prevent duplicates and limit history
        if !self.clipboardItems.contains(where: { $0.content == pasteboard }) {
            self.clipboardItems.insert(newItem, at: 0)
            
            if self.clipboardItems.count > maxItems {
                self.clipboardItems.removeLast()
            }
        }
    }
    
    func copyToClipboard(_ item: ClipboardItem) {
        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()
        pasteboard.setString(item.content, forType: .string)
    }
    
    func deleteItem(_ item: ClipboardItem) {
        clipboardItems.removeAll { $0.id == item.id }
    }
    
    func clearAllItems() {
        clipboardItems.removeAll()
    }
}
