//
//  SearchViewModel.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation
import Domain

@MainActor
@Observable
public final class SearchViewModel {
    
    var query: String = ""
    private(set) var state: SearchState = .idle
   
    private let searchTracks: any SearchTracksUseCase
    private let debounce: Duration
    @ObservationIgnored private(set) var searchTask: Task<Void, Never>?
    
    public init(searchTracks: any SearchTracksUseCase, debounce: Duration = .milliseconds(300)) {
        self.searchTracks = searchTracks
        self.debounce = debounce
    }
    
    func search() {
        searchTask?.cancel()
        
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !term.isEmpty else {
            state = .idle
            return
        }
        
        state = .loading
        searchTask = Task {
            do {
                try await Task.sleep(for: debounce)
                let tracks = try await searchTracks.execute(query: term)
                guard !Task.isCancelled else { return }
                state = tracks.isEmpty ? .empty : .loaded(tracks)
            } catch {
                guard !Task.isCancelled else { return }
                state = .failed((error as? SearchError)?.message ?? "Ha ocurrido un error inesperado")
            }
        }
    }
    
}
