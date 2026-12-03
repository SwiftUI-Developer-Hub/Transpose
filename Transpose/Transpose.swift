//
//  Transpose.swift
//  Transpose
//
//  Created by BAproduction on 12/2/26.
//
import SwiftUI

@main
struct Transpose: App {
    var body: some Scene {
        MenuBarExtra {
            ContentView()
        } label: {
            Label("Transpose", systemImage: "plus.forwardslash.minus")
        }
        .menuBarExtraStyle(.window)
    }
}
