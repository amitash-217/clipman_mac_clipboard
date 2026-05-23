//
//  AppDelegate.swift
//  clipman
//
//  Created by Amitash M S on 20/11/24.
//

import Foundation
import SwiftUI
import AppKit
import HotKey

class GlobalHotKeyManager {
    static let shared = GlobalHotKeyManager()
    private var hotKey: HotKey?
    
    func setupHotKey(action: @escaping () -> Void) {
        // Option + V
        hotKey = HotKey(key: .v, modifiers: [.control])
        hotKey?.keyDownHandler = action
        
        // Alternatively, try different modifiers if this doesn't work
        // Examples:
        // HotKey(key: .v, modifiers: [.command])
        // HotKey(key: .v, modifiers: [.control])
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem!
    private var popover: NSPopover!
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        
        // Hide the app from the app switcher
        NSApp.setActivationPolicy(.prohibited)
        
        // Setup status bar item
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusItem.button {
            button.image = NSImage(systemSymbolName: "doc.on.clipboard", accessibilityDescription: "Clipboard")
        }
        
        // Setup popover
        popover = NSPopover()
        let contentView = ClipboardHistoryView()
        popover.contentViewController = NSHostingController(rootView: contentView)
        popover.behavior = .transient
        
        // Setup global hotkey
        GlobalHotKeyManager.shared.setupHotKey { [weak self] in
            self?.togglePopover(nil)
        }
        
        // Add click handler to status bar item
        statusItem.button?.target = self
        statusItem.button?.action = #selector(togglePopover(_:))
    }
    
    @objc func togglePopover(_ sender: Any?) {
        guard let button = statusItem.button else { return }
        
        if popover.isShown {
            popover.performClose(sender)
        } else {
            popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
        }
    }
}
