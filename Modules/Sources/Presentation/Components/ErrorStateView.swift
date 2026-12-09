//
//  SwiftUIView.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//

import SwiftUI

struct ErrorStateView: View {
    
    var title: String = "¡Ups!"
    var image: String = "icloud.slash.fill"
    var message: String = "Parece que algo no ha ido bien"

    var body: some View {
        ContentUnavailableView(
            title,
            systemImage: image,
            description: Text(message)
        )
    }
    
}

#Preview {
    ErrorStateView()
}
