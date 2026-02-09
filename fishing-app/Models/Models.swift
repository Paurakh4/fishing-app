import Foundation
import CoreLocation

struct FishingReport: Identifiable {
    let id = UUID()
    let title: String
    let location: String
    let region: String
    let date: Date
    let snippet: String
    let author: String
    let fullText: String
}

struct EmergencyOrder: Identifiable {
    let id = UUID()
    let orderNumber: String
    let title: String
    let effectiveDate: Date
    let expirationDate: Date?
    let area: String
    let status: OrderStatus
    let summary: String
    
    enum OrderStatus {
        case active
        case expired
        case upcoming
    }
}

struct FishSpecies: Identifiable {
    let id = UUID()
    let name: String
    let scientificName: String
    let description: String
    let imageName: String // Placeholder for asset name
    let family: String
}

struct FishingLocation: Identifiable {
    let id = UUID()
    let name: String
    let type: LocationType
    let coordinate: CLLocationCoordinate2D
    let description: String
    
    enum LocationType {
        case boatLaunch
        case stockedLake
        case countingStation
        case fishingSpot
    }
}

// Mock Data Helpers
extension FishingReport {
    static let mocks = [
        FishingReport(
            title: "Strong Coho Run in Resurrection Bay",
            location: "Seward",
            region: "Southcentral",
            date: Date(),
            snippet: "Anglers are reporting excellent silver salmon fishing near Pony Cove...",
            author: "Area Biologist",
            fullText: "Full report content goes here..."
        ),
        FishingReport(
            title: "Kenai River Sockeye Slowing Down",
            location: "Kenai River",
            region: "Southcentral",
            date: Date().addingTimeInterval(-86400 * 2),
            snippet: "The late run sockeye are tapering off, but trout fishing is picking up...",
            author: "Area Biologist",
            fullText: "Full report content goes here..."
        )
    ]
}

extension EmergencyOrder {
    static let mocks = [
        EmergencyOrder(
            orderNumber: "2-RS-1-28-24",
            title: "Kenai River Sockeye Bag Limit Increased",
            effectiveDate: Date(),
            expirationDate: nil,
            area: "Kenai River",
            status: .active,
            summary: "Bag limit for sockeye salmon increased to 6 per day, 12 in possession."
        ),
        EmergencyOrder(
            orderNumber: "2-KS-1-08-24",
            title: "King Salmon Closed in Cook Inlet",
            effectiveDate: Date().addingTimeInterval(-86400 * 10),
            expirationDate: nil,
            area: "Cook Inlet Saltwater",
            status: .active,
            summary: "Retention of king salmon prohibited in all Cook Inlet saltwaters."
        )
    ]
}

extension FishSpecies {
    static let mocks = [
        FishSpecies(name: "Chinook (King) Salmon", scientificName: "Oncorhynchus tshawytscha", description: "Largest of the Pacific salmon.", imageName: "chinook", family: "Salmon"),
        FishSpecies(name: "Coho (Silver) Salmon", scientificName: "Oncorhynchus kisutch", description: "Known for their acrobatic fights.", imageName: "coho", family: "Salmon"),
        FishSpecies(name: "Sockeye (Red) Salmon", scientificName: "Oncorhynchus nerka", description: "Prized for their red flesh.", imageName: "sockeye", family: "Salmon")
    ]
}
