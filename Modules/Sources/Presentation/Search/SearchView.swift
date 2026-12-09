//
//  SearchView.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//

import SwiftUI
import Domain

public struct SearchView: View {
    
    @Bindable var viewModel: SearchViewModel
    
    public init(viewModel: SearchViewModel) {
        self.viewModel = viewModel
    }
    
    public var body: some View {
        NavigationStack {
            content
                .navigationTitle("Buscar música")
                .navigationDestination(for: Track.self) { track in
                    TrackDetailView(track: track)
                }
                .searchable(text: $viewModel.query, prompt: "Canción o artista")
                .onChange(of: viewModel.query) {
                    viewModel.search()
                }
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle:
            EmptyStateView()
        case .loading:
            LoadingStateView()
        case .empty:
            ContentUnavailableView.search(text: viewModel.query)
        case .failed(let message):
            ErrorStateView(message: message)
        case .loaded(let tracks):
            List(tracks) { track in
                NavigationLink(value: track) {
                    TrackRowView(track: track)
                }
            }
        }
    }
    
}

#Preview {
    SearchView(viewModel: SearchViewModel(searchTracks: PreviewSearchTracksUseCase()))
}
