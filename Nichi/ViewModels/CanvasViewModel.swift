// MARK: - ViewModels/CanvasViewModel.swift
import Foundation
import PencilKit
import SwiftUI

class CanvasViewModel: ObservableObject {
    @Published var drawing = PKDrawing()
    @Published var selectedTool: PKInkingTool
    @Published var isDrawing = false
    
    // Tool presets that feel analog
    private let pencilTool = PKInkingTool(.pencil, color: .black, width: 2)
    private let penTool = PKInkingTool(.pen, color: .black, width: 1.5)
    private let markerTool = PKInkingTool(.marker, color: .blue, width: 8)
    
    init() {
        selectedTool = pencilTool
    }
    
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
        drawing = PKDrawing()
        HapticManager.shared.longPress()
    }
    
    // MARK: - Drawing State
    func startDrawing() {
        isDrawing = true
    }
    
    func endDrawing() {
        isDrawing = false
    }
    
    // MARK: - Export/Import
    func exportDrawing() -> Data {
        return drawing.dataRepresentation()
    }
    
    func importDrawing(from data: Data) throws {
        drawing = try PKDrawing(data: data)
    }
}
