// MARK: - Drawing/Stroke.swift
import Foundation
import PencilKit

struct Stroke: Codable, Identifiable {
    let id = UUID()
    let points: [StrokePoint]
    let ink: InkData
    let transform: CGAffineTransform
    
    struct StrokePoint: Codable {
        let location: CGPoint
        let timeOffset: TimeInterval
        let size: CGSize
        let opacity: CGFloat
        let force: CGFloat
        let azimuth: CGFloat
        let altitude: CGFloat
    }
    
    struct InkData: Codable {
        let inkType: String
        let color: ColorData
        let width: CGFloat
        
        struct ColorData: Codable {
            let red: CGFloat
            let green: CGFloat
            let blue: CGFloat
            let alpha: CGFloat
        }
    }
}
