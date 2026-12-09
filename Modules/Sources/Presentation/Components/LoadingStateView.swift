//
//  LoadingStateView.swift
//  Modules
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//

import SwiftUI

struct LoadingStateView: View {
    
    var title: String = "Buscando..."
    
    var body: some View {
        VStack {
            ProgressView()
                .controlSize(.large)
            Text(title)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    LoadingStateView()
}
