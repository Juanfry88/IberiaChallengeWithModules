//
//  SearchState.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Domain

enum SearchState: Equatable {
    case idle
    case loading
    case loaded([Track])
    case empty
    case failed(String)
}
