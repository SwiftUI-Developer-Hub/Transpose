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

enum Accidental: String, CaseIterable, Identifiable {
    case sharps = "Sharps (#)"
    case flats = "Flats (b)"
    var id: String { rawValue }
}

enum Transposer {
    static let sharps = ["C","C#","D","D#","E","F","F#","G","G#","A","A#","B"]
    static let flats  = ["C","Db","D","Eb","E","F","Gb","G","Ab","A","Bb","B"]

    static func index(of note: String) -> Int? {
        if let i = sharps.firstIndex(of: note) { return i }
        return flats.firstIndex(of: note)
    }

    static func transpose(_ text: String, steps: Int, style: Accidental) -> String {
        var out = ""
        var token = ""
        let separators: Set<Character> = [" ", "\n", "\t", "|", ","]
        for ch in text {
            if separators.contains(ch) {
                out += transposeToken(token, steps: steps, style: style)
                out.append(ch)
                token = ""
            } else {
                token.append(ch)
            }
        }
        out += transposeToken(token, steps: steps, style: style)
        return out
    }

    private static func transposeToken(_ token: String, steps: Int, style: Accidental) -> String {
        token
            .split(separator: "/", omittingEmptySubsequences: false)
            .map { transposeSingle(String($0), steps: steps, style: style) }
            .joined(separator: "/")
    }

    private static func transposeSingle(_ s: String, steps: Int, style: Accidental) -> String {
        guard let first = s.first, "ABCDEFG".contains(first) else { return s }
        var root = String(first)
        var rest = s.dropFirst()
        if let acc = rest.first, acc == "#" || acc == "b" {
            root.append(acc)
            rest = rest.dropFirst()
        }
        guard let idx = index(of: root) else { return s }
        let new = ((idx + steps) % 12 + 12) % 12
        let name = (style == .sharps ? sharps : flats)[new]
        return name + rest
    }
}

extension String {
    var display: String {
        self
            .replacingOccurrences(of: "#", with: "♯")
            .replacingOccurrences(of: "b", with: "♭")
    }
}
