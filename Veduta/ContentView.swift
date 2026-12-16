//
//  ContentView.swift
//  Veduta
//
//  Created by Zeno Saletti on 01/12/2026.
//

import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @State private var model = ViewerModel()
    @State private var isImporterShown = false
    @Environment(\.displayScale) private var displayScale

    var body: some View {
        VStack {
            Group {
                if let image = model.image {
                    Image(decorative: image, scale: 1)
                        .resizable()
                        .scaledToFit()
                } else if let errorMessage = model.errorMessage {
                    Text(errorMessage)
                        .foregroundStyle(.red)
                } else {
                    Text("Open a photo with ⌘O")
                        .foregroundStyle(.secondary)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .onGeometryChange(for: CGSize.self) { proxy in
                proxy.size
            } action: { newSize in
                model.viewSize = CGSize(width: newSize.width * displayScale, height: newSize.height * displayScale)
            }
            VStack {
                Text("Exposure")
                Slider(value: $model.parameters.exposure, in: -3...3)
                Text("Contrast")
                Slider(value: $model.parameters.contrast, in: -1...1)
                Text("Highlights")
                Slider(value: $model.parameters.highlights, in: -1...0)
                Text("Shadows")
                Slider(value: $model.parameters.shadows, in: -1...1)
            }
        }
        .frame(minWidth: 600, minHeight: 400)
        .toolbar {
            Button("Open", systemImage: "folder") {
                isImporterShown = true
            }
            .keyboardShortcut("o")
        }
        .fileImporter(isPresented: $isImporterShown, allowedContentTypes: [.jpeg, .heic, .rawImage]) { result in
            switch result {
            case .success(let url):
                Task {
                    let hasAccess = url.startAccessingSecurityScopedResource()
                    defer {
                        if hasAccess { url.stopAccessingSecurityScopedResource() }
                    }
                    await model.open(url: url)
                }
            case .failure(let error):
                model.errorMessage = error.localizedDescription
            }
        }
    }
}

#Preview {
    ContentView()
}
