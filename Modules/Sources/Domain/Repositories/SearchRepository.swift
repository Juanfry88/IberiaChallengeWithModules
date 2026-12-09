//
//  SearchRepository.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//

public protocol SearchRepository {
    func searchTracks(query: String) async throws -> [Track]
}
