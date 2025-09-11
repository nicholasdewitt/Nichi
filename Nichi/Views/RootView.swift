// MARK: - Views/RootView.swift
import SwiftUI

struct RootView: View {
    @StateObject private var journalViewModel = JournalViewModel()
    @StateObject private var canvasViewModel = CanvasViewModel()
    @StateObject private var orientationManager = OrientationManager()
    
    var body: some View {
        ZStack {
            // Main journal interface
            if journalViewModel.isShowingTableOfContents {
                TableOfContentsView(
                    journalViewModel: journalViewModel
                )
            } else {
                Group {
                    if orientationManager.isLandscape {
                        SpreadView(
                            journalViewModel: journalViewModel,
                            canvasViewModel: canvasViewModel
                        )
                    } else {
                        SinglePageView(
                            journalViewModel: journalViewModel,
                            canvasViewModel: canvasViewModel
                        )
                    }
                }
            }
            
            // Toolbar overlay
//            VStack {
//                Spacer()
//                ToolbarView(
//                    journalViewModel: journalViewModel,
//                    canvasViewModel: canvasViewModel
//                )
//                .padding(.bottom, 20)
//            }
        }
        .statusBarHidden()
    }
}
