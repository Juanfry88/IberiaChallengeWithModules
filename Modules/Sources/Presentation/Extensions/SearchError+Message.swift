//
//  SearchError+Message.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Domain

extension SearchError {
    var message: String {
        switch self {
            case .connectivity: "Sin conexión. Comprueba tu red"
            case .server: "El servicio no está disponible en este momento"
            case .invalidResponse: "No se han podido leer los resultados"
        }
    }
}
