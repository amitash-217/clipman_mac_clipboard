//
//  clipmanApp.swift
//  clipman
//
//  Created by Amitash M S on 20/11/24.
//

import SwiftUI

@main
struct ClipboardHistoryApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        Settings {
            EmptyView() // This avoids creating a default window.
        }
    }
}
