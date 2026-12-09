//
//  SearchTracksUseCase.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation

public protocol SearchTracksUseCase {
    func execute(query: String) async throws -> [Track]
}

public struct DefaultSearchTracksUseCase: SearchTracksUseCase {
    
    private let repository: any SearchRepository
    
    public init(repository: any SearchRepository) {
        self.repository = repository
    }
    
    public func execute(query: String) async throws -> [Track] {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !term.isEmpty else { return [] }
        return try await repository.searchTracks(query: term)
    }
    
}
