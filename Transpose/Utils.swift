//
//  Utils.swift
//  Transpose
//
//  Created by BAproduction on 12/2/26.
//

import SwiftUI
import Foundation

enum KeyMode: String, CaseIterable, Identifiable {
    case major = "Major"
    case minor = "Minor"

    var id: Self { self }
}

extension String {
    var display: String {
        self
            .replacingOccurrences(of: "#", with: "♯")
            .replacingOccurrences(of: "b", with: "♭")
    }
}
