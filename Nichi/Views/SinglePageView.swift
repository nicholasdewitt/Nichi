// MARK: - Views/SinglePageView.swift
import SwiftUI

struct SinglePageView: View {
    @ObservedObject var journalViewModel: JournalViewModel
    @ObservedObject var canvasViewModel: CanvasViewModel
    @GestureState private var dragOffset = CGSize.zero
    @State private var currentPageOffset: CGFloat = 0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .topLeading) {
                Color.brown.opacity(0.1)
                    .ignoresSafeArea()
                
                // Main page
                DayPageView(
                    pageData: journalViewModel.currentPageData,
                    canvasViewModel: canvasViewModel,
                    isLeftPage: false
                )
                //.padding(.horizontal, 40)
                //.padding(.vertical, 60)
                .offset(x: currentPageOffset + dragOffset.width)
                .gesture(
                    DragGesture()
                        .updating($dragOffset) { value, state, _ in
                            state = value.translation
                        }
                        .onEnded { value in
                            handlePageTurn(translation: value.translation, geometry: geometry)
                        }
                )
                .animation(.spring(response: 0.6, dampingFraction: 0.8), value: currentPageOffset)
                
                // Toolbar buttons in top-left
                toolbarButtons
                    .padding(.top, 10)
                    .padding(.leading, 20)
            }
        }
    }
    
    private func handlePageTurn(translation: CGSize, geometry: GeometryProxy) {
        let threshold: CGFloat = geometry.size.width * 0.3
        
        if translation.width > threshold {
            journalViewModel.previousDay()
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                currentPageOffset = geometry.size.width
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                currentPageOffset = 0
            }
        } else if translation.width < -threshold {
            journalViewModel.nextDay()
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                currentPageOffset = -geometry.size.width
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                currentPageOffset = 0
            }
        }
    }
    
    // MARK: - Toolbar Buttons
    private var toolbarButtons: some View {
        HStack(spacing: 16) {
            Button(action: journalViewModel.previousDay) {
                Image(systemName: "chevron.left")
            }
            Button(action: journalViewModel.showTableOfContents) {
                Image(systemName: "book.closed")
            }
            Button(action: journalViewModel.goToToday) {
                Image(systemName: "calendar")
            }
            Button(action: canvasViewModel.selectPencil) {
                Image(systemName: "pencil")
            }
            Button(action: canvasViewModel.selectPen) {
                Image(systemName: "pencil.tip")
            }
            Button(action: canvasViewModel.selectMarker) {
                Image(systemName: "highlighter")
            }
            Button(action: canvasViewModel.clearCanvas) {
                Image(systemName: "trash")
            }
            Button(action: journalViewModel.nextDay) {
                Image(systemName: "chevron.right")
            }
        }
        .foregroundColor(.sepia)
        .font(.system(size: 16, weight: .medium))
    }
}
