//
//  CacheRepository.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation
import Domain

public struct CacheRepository: SearchRepository {
    
    private let repository: any SearchRepository
    private let cache: SearchCache
    
    public init(repository: any SearchRepository, cache: SearchCache) {
        self.repository = repository
        self.cache = cache
    }
    
    //Si están en cache las devuelve y sino las pide a Itunes
    public func searchTracks(query: String) async throws -> [Track] {
        let key = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        
        //Si está cacheado lo devolvemos de cache
        if let cachedTracks = await cache.tracks(for: key) {
            return cachedTracks
        }
        
        //Sino hacemos la peticion y GUARDAMOS
        let result = try await repository.searchTracks(query: query)
        await cache.save(tracks: result, query: key)
        return result
    }
    
}
