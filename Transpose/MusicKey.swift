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

    var scale: [String] {
        let iv = isMinor ? [0,2,3,5,7,8,10] : [0,2,4,5,7,9,11]
        let table = useFlats ? Transposer.flats : Transposer.sharps
        return iv.map { table[(pitch + $0) % 12] }
    }

    static let pitchOf: [String: Int] = [
        "C":0,"B#":0,"C#":1,"Db":1,"D":2,"D#":3,"Eb":3,"E":4,"Fb":4,"E#":5,"F":5,
        "F#":6,"Gb":6,"G":7,"G#":8,"Ab":8,"A":9,"A#":10,"Bb":10,"B":11,"Cb":11
    ]

    static let majors: [MusicKey] = [
        "C","G","D","A","E","F","Bb","Eb","Ab","Db","B","F#","Gb","C#","Cb"
    ].map { n in
        let flats = ["Cb","Gb","Db","Ab","Eb","Bb","F"].contains(n)
        return MusicKey(name: n, pitch: pitchOf[n]!, isMinor: false, useFlats: flats)
    }

    static let minors: [MusicKey] = [
        "A","E","D","B","G","C","F#","C#","F","G#","Bb","Eb","D#","A#","Ab"
    ].map { n in
        let flats = ["Ab","Eb","Bb","F","C","G","D"].contains(n)
        return MusicKey(name: n + "m", pitch: pitchOf[n]!, isMinor: true, useFlats: flats)
    }

    static let all = majors + minors

    static func chromatic(minor: Bool) -> [MusicKey] {
        let names = ["C","Db","D","Eb","E","F","F#","G","Ab","A","Bb","B"]
        let flatKeys = minor ? ["Eb","Bb","F","C","G","D"] : ["Db","Eb","F","Ab","Bb"]
        return names.enumerated().map { i, n in
            MusicKey(name: n + (minor ? "m" : ""), pitch: i, isMinor: minor,
                     useFlats: flatKeys.contains(n))
        }
    }
}
