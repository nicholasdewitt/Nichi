// MARK: - Models/PageData.swift
import Foundation
import PencilKit

class PageData: ObservableObject {
    @Published var drawing: PKDrawing
    @Published var entry: JournalEntry?
    
    init(drawing: PKDrawing = PKDrawing(), entry: JournalEntry? = nil) {
        self.drawing = drawing
        self.entry = entry
    }
    
    func save() throws {
        guard let entry = entry else { return }
        try PersistenceManager.shared.saveDrawing(drawing, for: entry.date)
        try PersistenceManager.shared.saveJournalEntry(entry)
    }
    
    func load(for date: Date) throws {
        if let existingDrawing = try PersistenceManager.shared.loadDrawing(for: date) {
            self.drawing = existingDrawing
        } else {
            self.drawing = PKDrawing()
        }
        
        if let existingEntry = try PersistenceManager.shared.loadJournalEntry(for: date) {
            self.entry = existingEntry
        } else {
            self.entry = JournalEntry(date: date, drawing: nil, metadata: generateMetadata(for: date))
        }
    }
    
    private func generateMetadata(for date: Date) -> JournalEntry.PageMetadata {
        let calendar = Calendar.current
        let formatter = DateFormatter()
        
        formatter.dateFormat = "EEEE"
        let dayOfWeek = formatter.string(from: date)
        
        formatter.dateFormat = "MMMM"
        let monthName = formatter.string(from: date)
        
        let dayNumber = calendar.ordinality(of: .day, in: .year, for: date) ?? 1
        let weekNumber = calendar.component(.weekOfYear, from: date)
        let moonPhase = calculateMoonPhase(for: date)
        
        return JournalEntry.PageMetadata(
            dayNumber: dayNumber,
            weekNumber: weekNumber,
            moonPhase: moonPhase,
            dayOfWeek: dayOfWeek,
            monthName: monthName,
            quote: QuotesManager.shared.quote(for: date)
        )
    }
    
    private func calculateMoonPhase(for date: Date) -> JournalEntry.PageMetadata.MoonPhase {
        let daysSinceNewMoon = Int(date.timeIntervalSince1970 / 86400) % 29
        switch daysSinceNewMoon {
        case 0...2: return .newMoon
        case 3...6: return .waxingCrescent
        case 7...9: return .firstQuarter
        case 10...13: return .waxingGibbous
        case 14...16: return .fullMoon
        case 17...20: return .waningGibbous
        case 21...23: return .lastQuarter
        case 24...28: return .waningCrescent
        default: return .newMoon
        }
    }
}
