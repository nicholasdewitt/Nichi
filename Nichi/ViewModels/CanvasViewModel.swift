// MARK: - ViewModels/CanvasViewModel.swift
import Foundation
import PencilKit
import SwiftUI

class CanvasViewModel: ObservableObject {
    // Current drawing state (not published)
    var currentDrawing: PKDrawing? = PKDrawing()
    
    // Tool selection is still published so UI buttons (if any) can react
    @Published var selectedTool: PKTool
    
    // Tool presets that feel analog
    private let pencilTool = PKInkingTool(.pencil, color: .black, width: 3)
    private let penTool = PKInkingTool(.pen, color: .black, width: 2)
    private let markerTool = PKInkingTool(.marker, color: .blue, width: 8)
    
    init() {
        selectedTool = pencilTool
    }
    
    // MARK: - Tool Selection
    func selectPencil() {
        selectedTool = pencilTool
        HapticManager.shared.toolSelection()
    }
    
    func selectPen() {
        selectedTool = penTool
        HapticManager.shared.toolSelection()
    }
    
    func selectMarker() {
        selectedTool = markerTool
        HapticManager.shared.toolSelection()
    }
    
    func clearCanvas() {
        currentDrawing = PKDrawing()
        HapticManager.shared.longPress()
    }
    
    // MARK: - Drawing State (not published)
    // These can be useful if you later want analytics, logging, etc.
    func startDrawing() {
        // no-op for now
    }
    
    func endDrawing() {
        // no-op for now
    }
    
    // MARK: - Export/Import
    func exportDrawing() -> Data? {
        return currentDrawing?.dataRepresentation()
    }
    
    func importDrawing(from data: Data) throws {
        currentDrawing = try PKDrawing(data: data)
    }
}
