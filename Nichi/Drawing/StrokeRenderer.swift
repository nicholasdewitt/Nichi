// MARK: - Drawing/StrokeRenderer.swift
import Foundation
import SwiftUI
import PencilKit

class StrokeRenderer {
    static func renderStrokes(_ strokes: [Stroke], in rect: CGRect) -> PKDrawing {
        // Implementation for custom stroke rendering if needed
        // For now, we'll rely on PencilKit's native rendering
        return PKDrawing()
    }
    
    static func exportToImage(drawing: PKDrawing, size: CGSize) -> UIImage? {
        let image = drawing.image(from: CGRect(origin: .zero, size: size), scale: 1.0)
        return image
    }
}
