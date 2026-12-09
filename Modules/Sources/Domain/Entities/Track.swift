//
//  Track.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation

public struct Track: Identifiable, Hashable, Sendable {
    public let id: Int
    public let name: String
    public let artist: String
    public let album: String?
    public let artworkURL: URL?
    public let date: Date?
    
    public init(id: Int, name: String, artist: String, album: String?, artworkURL: URL?, date: Date?) {
        self.id = id
        self.name = name
        self.artist = artist
        self.album = album
        self.artworkURL = artworkURL
        self.date = date
    }
    
}
