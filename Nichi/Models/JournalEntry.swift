// MARK: - Models/JournalEntry.swift
import Foundation
import PencilKit

struct JournalEntry: Identifiable, Codable {
    let id = UUID()
    let date: Date
    var drawing: Data? // PKDrawing encoded as Data
    var metadata: PageMetadata
    
    struct PageMetadata: Codable {
        let dayNumber: Int // 1-365/366
        let weekNumber: Int // 1-52/53
        let moonPhase: MoonPhase
        let dayOfWeek: String
        let monthName: String
        let quote: String?
        
        enum MoonPhase: String, Codable, CaseIterable {
            case newMoon = "🌑"
            case waxingCrescent = "🌒"
            case firstQuarter = "🌓"
            case waxingGibbous = "🌔"
            case fullMoon = "🌕"
            case waningGibbous = "🌖"
            case lastQuarter = "🌗"
            case waningCrescent = "🌘"
        }
    }
}
