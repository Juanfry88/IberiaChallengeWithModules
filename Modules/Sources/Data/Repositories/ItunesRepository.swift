//
//  ItunesRepository.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation
import Domain

public struct ItunesRepository: SearchRepository {
    
    private let session: URLSession
    
    public init(session: URLSession = .withoutHTTPCache) {
        self.session = session
    }
    
    public func searchTracks(query: String) async throws -> [Track] {
        guard let url = ItunesAPI.searchURL(term: query) else { throw SearchError.invalidResponse }
        
        let data: Data
        let response: URLResponse
        
        do {
            (data, response) = try await session.data(from: url)
        } catch {
            if Task.isCancelled { throw CancellationError() } //Cuando se cancela una busqueda, URLSession lanza un error, que cae por aqui
            throw SearchError.connectivity
        }
        
        guard let httpResponse = response as? HTTPURLResponse else { throw SearchError.invalidResponse }
        guard (200..<300).contains(httpResponse.statusCode) else { throw SearchError.server }
        
        do {
            let responseDTO = try JSONDecoder().decode(ItunesResponseDTO.self, from: data)
            return responseDTO.results.compactMap{ $0.toDomain() }
        } catch {
            throw SearchError.invalidResponse
        }
    }
    
}
