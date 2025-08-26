// MARK: - Views/SinglePageView.swift
import SwiftUI

struct SinglePageView: View {
    @ObservedObject var journalViewModel: JournalViewModel
    @ObservedObject var canvasViewModel: CanvasViewModel
    @GestureState private var dragOffset = CGSize.zero
    @State private var currentPageOffset: CGFloat = 0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.brown.opacity(0.1) // Paper texture background
                    .ignoresSafeArea()
                
                // Main page
                DayPageView(
                    pageData: journalViewModel.currentPageData,
                    canvasViewModel: canvasViewModel,
                    isLeftPage: false
                )
                .padding(.horizontal, 40)
                .padding(.vertical, 60)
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
            }
        }
    }
    
    private func handlePageTurn(translation: CGSize, geometry: GeometryProxy) {
        let threshold: CGFloat = geometry.size.width * 0.3
        
        if translation.width > threshold {
            // Swipe right - go to previous day
            journalViewModel.previousDay()
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                currentPageOffset = geometry.size.width
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                currentPageOffset = 0
            }
        } else if translation.width < -threshold {
            // Swipe left - go to next day
            journalViewModel.nextDay()
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                currentPageOffset = -geometry.size.width
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                currentPageOffset = 0
            }
        }
    }
}
