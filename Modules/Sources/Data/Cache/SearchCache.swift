//
//  SearchCache.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation
import Domain

public actor SearchCache {
    
    private struct Entry {
        let tracks: [Track]
        let expirationDate: Date
    }
    
    private var entries: [String: Entry] = [:]
    private let timeToLive: TimeInterval
    private let now: @Sendable () -> Date
    
    public init(timeToLive: TimeInterval, now: @Sendable @escaping () -> Date = { Date() }) {
        self.timeToLive = timeToLive
        self.now = now
    }
    
    func tracks(for query: String) -> [Track]? {
        guard let entry = entries[query] else { return nil }
        guard now() < entry.expirationDate else {
            entries[query] = nil
            return nil
        }
        return entry.tracks
    }
    
    func save(tracks: [Track], query: String) {
        entries[query] = Entry(tracks: tracks, expirationDate: now().addingTimeInterval(timeToLive))
    }
    
}
