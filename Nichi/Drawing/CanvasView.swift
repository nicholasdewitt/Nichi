// MARK: - Drawing/CanvasView.swift
import SwiftUI
import PencilKit

struct CanvasView: UIViewRepresentable {
    @ObservedObject var canvasViewModel: CanvasViewModel
    
    func makeUIView(context: Context) -> PKCanvasView {
        let canvasView = PKCanvasView()
        
        // Configure for paper-like feel
        canvasView.backgroundColor = UIColor(Color.paperBackground)
        canvasView.isOpaque = true
        canvasView.tool = canvasViewModel.selectedTool
        canvasView.delegate = context.coordinator
        
        // Start with any existing drawing if loaded
        if let initialDrawing = canvasViewModel.currentDrawing {
            canvasView.drawing = initialDrawing
        }
        
        return canvasView
    }
    
    func updateUIView(_ canvasView: PKCanvasView, context: Context) {
        // Just assign; PKCanvasView handles it fine
        canvasView.tool = canvasViewModel.selectedTool
        
        // If a drawing was loaded externally, sync it once
        if let drawing = canvasViewModel.currentDrawing,
           canvasView.drawing != drawing {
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
            
            // Store latest drawing inside the view model (not published every stroke)
            parent.canvasViewModel.currentDrawing = canvasView.drawing
        }
    }
}
