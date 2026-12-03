//
//  MusicKey.swift
//  Transpose
//
//  Created by BAproduction on 12/2/26.
//

import Foundation

struct MusicKey: Identifiable, Hashable {
    let name: String
    let pitch: Int
    let isMinor: Bool
    let useFlats: Bool

    var id: String { name }

    // Key-specific natural major and minor scale spellings.
    var scale: [String] {
        Self.scales[name] ?? []
    }

    static let pitchOf: [String: Int] = [
        "C": 0, "B#": 0,
        "C#": 1, "Db": 1,
        "D": 2,
        "D#": 3, "Eb": 3,
        "E": 4, "Fb": 4,
        "E#": 5, "F": 5,
        "F#": 6, "Gb": 6,
        "G": 7,
        "G#": 8, "Ab": 8,
        "A": 9,
        "A#": 10, "Bb": 10,
        "B": 11, "Cb": 11
    ]

    // Explicit scale spelling prevents incorrect enharmonic notes.
    private static let scales: [String: [String]] = [

        // Major scales
        "C":  ["C", "D", "E", "F", "G", "A", "B"],
        "G":  ["G", "A", "B", "C", "D", "E", "F#"],
        "D":  ["D", "E", "F#", "G", "A", "B", "C#"],
        "A":  ["A", "B", "C#", "D", "E", "F#", "G#"],
        "E":  ["E", "F#", "G#", "A", "B", "C#", "D#"],
        "F":  ["F", "G", "A", "Bb", "C", "D", "E"],
        "Bb": ["Bb", "C", "D", "Eb", "F", "G", "A"],
        "Eb": ["Eb", "F", "G", "Ab", "Bb", "C", "D"],
        "Ab": ["Ab", "Bb", "C", "Db", "Eb", "F", "G"],
        "Db": ["Db", "Eb", "F", "Gb", "Ab", "Bb", "C"],
        "B":  ["B", "C#", "D#", "E", "F#", "G#", "A#"],
        "F#": ["F#", "G#", "A#", "B", "C#", "D#", "E#"],
        "Gb": ["Gb", "Ab", "Bb", "Cb", "Db", "Eb", "F"],
        "C#": ["C#", "D#", "E#", "F#", "G#", "A#", "B#"],
        "Cb": ["Cb", "Db", "Eb", "Fb", "Gb", "Ab", "Bb"],

        // Natural minor scales
        "Am":  ["A", "B", "C", "D", "E", "F", "G"],
        "Em":  ["E", "F#", "G", "A", "B", "C", "D"],
        "Dm":  ["D", "E", "F", "G", "A", "Bb", "C"],
        "Bm":  ["B", "C#", "D", "E", "F#", "G", "A"],
        "Gm":  ["G", "A", "Bb", "C", "D", "Eb", "F"],
        "Cm":  ["C", "D", "Eb", "F", "G", "Ab", "Bb"],
        "F#m": ["F#", "G#", "A", "B", "C#", "D", "E"],
        "C#m": ["C#", "D#", "E", "F#", "G#", "A", "B"],
        "Fm":  ["F", "G", "Ab", "Bb", "C", "Db", "Eb"],
        "G#m": ["G#", "A#", "B", "C#", "D#", "E", "F#"],
        "Bbm": ["Bb", "C", "Db", "Eb", "F", "Gb", "Ab"],
        "Ebm": ["Eb", "F", "Gb", "Ab", "Bb", "Cb", "Db"],
        "D#m": ["D#", "E#", "F#", "G#", "A#", "B", "C#"],
        "A#m": ["A#", "B#", "C#", "D#", "E#", "F#", "G#"],
        "Abm": ["Ab", "Bb", "Cb", "Db", "Eb", "Fb", "Gb"]
    ]

    static let majors: [MusicKey] = [
        "C", "G", "D", "A", "E",
        "F", "Bb", "Eb", "Ab", "Db",
        "B", "F#", "Gb", "C#", "Cb"
    ].map { name in
        let flats = ["Cb", "Gb", "Db", "Ab", "Eb", "Bb", "F"].contains(name)

        return MusicKey(
            name: name,
            pitch: pitchOf[name]!,
            isMinor: false,
            useFlats: flats
        )
    }

    static let minors: [MusicKey] = [
        "A", "E", "D", "B", "G",
        "C", "F#", "C#", "F", "G#",
        "Bb", "Eb", "D#", "A#", "Ab"
    ].map { name in
        let flats = ["Bb", "Eb", "Ab"].contains(name)

        return MusicKey(
            name: name + "m",
            pitch: pitchOf[name]!,
            isMinor: true,
            useFlats: flats
        )
    }

    static let all = majors + minors

    // Chromatic key choices for transposition.
    static func chromatic(minor: Bool) -> [MusicKey] {
        let names = minor
            ? ["C", "C#", "D", "Eb", "E", "F",
               "F#", "G", "G#", "A", "Bb", "B"]
            : ["C", "Db", "D", "Eb", "E", "F",
               "F#", "G", "Ab", "A", "Bb", "B"]

        return names.map { name in
            let flats = minor
                ? ["Eb", "Bb"].contains(name)
                : ["Db", "Eb", "Ab", "Bb"].contains(name)

            return MusicKey(
                name: name + (minor ? "m" : ""),
                pitch: pitchOf[name]!,
                isMinor: minor,
                useFlats: flats
            )
        }
    }
}
