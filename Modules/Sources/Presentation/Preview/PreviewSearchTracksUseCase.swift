//
//  PreviewSearchTracksUseCase.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
#if DEBUG
import Foundation
import Domain

struct PreviewSearchTracksUseCase: SearchTracksUseCase {
    func execute(query: String) async throws -> [Track] {
        [
            Track(id: 1, name: "Yellow", artist: "Coldplay", album: "Parachutes", artworkURL: nil, date: .now),
            Track(id: 2, name: "Clocks", artist: "Coldplay", album: "A Rush of Blood to the Head", artworkURL: nil, date: .now)
        ]
    }
}
#endif
