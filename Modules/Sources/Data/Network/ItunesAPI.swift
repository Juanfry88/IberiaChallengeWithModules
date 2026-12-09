//
//  ItunesAPI.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation

enum ItunesAPI {
    static let baseURL: URL = URL(string: "https://itunes.apple.com")!
    
    //https://itunes.apple.com/search?term=rosalia&media=music&entity=song&limit=50&country=ES
    static func searchURL(term: String) -> URL? {
        var components = URLComponents(url: baseURL.appending(path: "search"), resolvingAgainstBaseURL: false)
        components?.queryItems = [
            URLQueryItem(name: "term", value: term),
            URLQueryItem(name: "media", value: "music"),
            URLQueryItem(name: "entity", value: "song"),
            URLQueryItem(name: "limit", value: "50"),
            URLQueryItem(name: "country", value: "ES")
        ]
        
        return components?.url
    }
}
