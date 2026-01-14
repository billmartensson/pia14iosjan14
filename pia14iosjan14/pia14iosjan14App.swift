//
//  pia14iosjan14App.swift
//  pia14iosjan14
//
//  Created by BillU on 2026-01-14.
//

import SwiftUI

@main
struct pia14iosjan14App: App {
    
    
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .commands() {
            
            CommandGroup(after: .newItem) {
                Button("New Fancy Thing") {
                    
                }
            }
            
            CommandMenu("PIA14") {
                Button("Do stuff") {
                    
                }
            }
        }
    }
}
