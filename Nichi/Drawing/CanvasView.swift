// MARK: - Drawing/CanvasView.swift
import SwiftUI
import PencilKit

struct CanvasView: UIViewRepresentable {
    @Binding var drawing: PKDrawing
    @ObservedObject var canvasViewModel: CanvasViewModel
    let isGridVisible: Bool = true
    
    func makeUIView(context: Context) -> PKCanvasView {
        let canvasView = PKCanvasView()
        
        // Configure for paper-like feel
        canvasView.backgroundColor = UIColor(Color.paperBackground)
        canvasView.isOpaque = true
        //canvasView.drawingPolicy = .anyInput // Allow finger + pencil
        canvasView.tool = canvasViewModel.selectedTool
        canvasView.drawing = drawing
        
        // Add delegate for drawing state
        canvasView.delegate = context.coordinator
        
        return canvasView
    }
    
    func updateUIView(_ canvasView: PKCanvasView, context: Context) {
        canvasView.tool = canvasViewModel.selectedTool
        if canvasView.drawing != drawing {
            canvasView.drawing = drawing
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, PKCanvasViewDelegate {
        let parent: CanvasView
        
        init(_ parent: CanvasView) {
            self.parent = parent
        }
        
        func canvasViewDidBeginUsingTool(_ canvasView: PKCanvasView) {
            parent.canvasViewModel.startDrawing()
        }
        
        func canvasViewDidEndUsingTool(_ canvasView: PKCanvasView) {
            parent.canvasViewModel.endDrawing()
            parent.drawing = canvasView.drawing
        }
    }
}

