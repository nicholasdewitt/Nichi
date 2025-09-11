//// MARK: - Views/ToolbarView.swift
//import SwiftUI
//
//struct ToolbarView: View {
//    @ObservedObject var journalViewModel: JournalViewModel
//    @ObservedObject var canvasViewModel: CanvasViewModel
//    @State private var isVisible = true
//    
//    var body: some View {
//        if isVisible {
//            HStack(spacing: 20) {
//                // Navigation
//                Button(action: journalViewModel.previousDay) {
//                    Image(systemName: "chevron.left")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.sepia)
//                }
//                
//                Button(action: journalViewModel.showTableOfContents) {
//                    Image(systemName: "book.closed")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.sepia)
//                }
//                
//                Button(action: journalViewModel.goToToday) {
//                    Image(systemName: "calendar")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.sepia)
//                }
//                
//                Spacer()
//                
//                // Drawing tools
//                Button(action: canvasViewModel.selectPencil) {
//                    Image(systemName: "pencil")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.sepia)
//                }
//                
//                Button(action: canvasViewModel.selectPen) {
//                    Image(systemName: "pencil.tip")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.sepia)
//                }
//                
//                Button(action: canvasViewModel.selectMarker) {
//                    Image(systemName: "highlighter")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.sepia)
//                }
//                
//                Button(action: canvasViewModel.clearCanvas) {
//                    Image(systemName: "trash")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.sepia)
//                }
//                
//                Spacer()
//                
//                Button(action: journalViewModel.nextDay) {
//                    Image(systemName: "chevron.right")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.sepia)
//                }
//            }
//            .padding(.horizontal, 30)
//            .padding(.vertical, 12)
//            .background(
//                Capsule()
//                    .fill(.ultraThinMaterial)
//                    .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
//            )
//            .opacity(canvasViewModel.isDrawing ? 0.3 : 1.0)
//            .animation(.easeInOut(duration: 0.2), value: canvasViewModel.isDrawing)
//        }
//    }
//}
