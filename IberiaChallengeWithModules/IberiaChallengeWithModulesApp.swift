//
//  IberiaChallengeWithModulesApp.swift
//  IberiaChallengeWithModules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//

import SwiftUI
import Domain
import Data
import Presentation

@main
struct IberiaChallengeWithModulesApp: App {
    
    /*@State private var searchViewModel: SearchViewModel
    
    init() {
        let repository = CacheRepository(repository: ItunesRepository(), cache: SearchCache(timeToLive: 5*60))
        let searchTracksUseCase = DefaultSearchTracksUseCase(repository: repository)
        _searchViewModel = State(initialValue: SearchViewModel(searchTracks: searchTracksUseCase))
    }*/
    
    @State private var searchViewModel = SearchViewModel(
        searchTracks: DefaultSearchTracksUseCase(
            repository: CacheRepository(
                repository: ItunesRepository(),
                cache: SearchCache(timeToLive: 5 * 60)
            )
        )
    )
    
    var body: some Scene {
        WindowGroup {
            SearchView(viewModel: searchViewModel)
        }
    }
}
