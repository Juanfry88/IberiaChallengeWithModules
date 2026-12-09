//
//  URLSession+NoCache.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation

extension URLSession {
    /// Sesión sin cache HTTP: el único cache de la app es `SearchCache`.
    public static let withoutHTTPCache: URLSession = {
        let configuration = URLSessionConfiguration.default
        configuration.requestCachePolicy = .reloadIgnoringLocalCacheData
        configuration.urlCache = nil
        return URLSession(configuration: configuration)
    }()
}
