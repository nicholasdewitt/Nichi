// MARK: - Helpers/PersistenceManager.swift
import Foundation
import PencilKit

class PersistenceManager {
    static let shared = PersistenceManager()
    private let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
    
    private init() {}
    
    // MARK: - Journal Entry Persistence
    func saveJournalEntry(_ entry: JournalEntry) throws {
        let url = journalFileURL(for: entry.date)
        let data = try JSONEncoder().encode(entry)
        try data.write(to: url)
    }
    
    func loadJournalEntry(for date: Date) throws -> JournalEntry? {
        let url = journalFileURL(for: date)
        guard FileManager.default.fileExists(atPath: url.path) else { return nil }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(JournalEntry.self, from: data)
    }
    
    func deleteJournalEntry(for date: Date) throws {
        let url = journalFileURL(for: date)
        try FileManager.default.removeItem(at: url)
    }
    
    // MARK: - Drawing Persistence
    func saveDrawing(_ drawing: PKDrawing, for date: Date) throws {
        let url = drawingFileURL(for: date)
        let data = drawing.dataRepresentation()
        try data.write(to: url)
    }
    
    func loadDrawing(for date: Date) throws -> PKDrawing? {
        let url = drawingFileURL(for: date)
        guard FileManager.default.fileExists(atPath: url.path) else { return nil }
        let data = try Data(contentsOf: url)
        return try PKDrawing(data: data)
    }
    
    func deleteDrawing(for date: Date) throws {
        let url = drawingFileURL(for: date)
        try FileManager.default.removeItem(at: url)
    }
    
    // MARK: - Entry Existence Check
    func hasEntry(for date: Date) -> Bool {
        let url = journalFileURL(for: date)
        return FileManager.default.fileExists(atPath: url.path)
    }
    
    func getAllEntryDates() -> [Date] {
        guard let entries = try? FileManager.default.contentsOfDirectory(at: journalsDirectory, includingPropertiesForKeys: nil) else {
            return []
        }
        
        return entries.compactMap { url in
            let filename = url.deletingPathExtension().lastPathComponent
            return Date.from(storageString: filename)
        }.sorted()
    }
    
    // MARK: - File URLs
    private var journalsDirectory: URL {
        let url = documentsDirectory.appendingPathComponent("Journals")
        try? FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }
    
    private var drawingsDirectory: URL {
        let url = documentsDirectory.appendingPathComponent("Drawings")
        try? FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }
    
    private func journalFileURL(for date: Date) -> URL {
        return journalsDirectory.appendingPathComponent("\(date.formattedForStorage).json")
    }
    
    private func drawingFileURL(for date: Date) -> URL {
        return drawingsDirectory.appendingPathComponent("\(date.formattedForStorage).drawing")
    }
}
