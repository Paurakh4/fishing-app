import SwiftUI

struct ReportsView: View {
    let reports = FishingReport.mocks
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(reports) { report in
                        NavigationLink(destination: ReportDetailView(report: report)) {
                            ReportCard(report: report)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(16)
            }
            .background(Theme.Colors.background)
            .navigationTitle("Fishing Reports")
            .navigationBarTitleDisplayMode(.large)
            .toolbarBackground(Theme.Colors.background, for: .navigationBar)
        }
    }
}

struct ReportCard: View {
    let report: FishingReport
    
    var body: some View {
        M3Card(elevation: 0) {
            VStack(alignment: .leading, spacing: 12) {
                // Header
                HStack {
                    VStack(alignment: .leading) {
                        Text(report.location)
                            .font(Theme.Typography.titleMedium)
                            .foregroundColor(Theme.Colors.onSurface)
                        Text(report.region)
                            .font(Theme.Typography.labelMedium)
                            .foregroundColor(Theme.Colors.onSurfaceVariant)
                    }
                    Spacer()
                    Text(timeAgo(from: report.date))
                        .font(Theme.Typography.labelSmall)
                        .foregroundColor(Theme.Colors.onSurfaceVariant)
                }
                
                // Content
                Text(report.title)
                    .font(Theme.Typography.headlineSmall)
                    .foregroundColor(Theme.Colors.onSurface)
                    .lineLimit(2)
                
                Text(report.snippet)
                    .font(Theme.Typography.bodyMedium)
                    .foregroundColor(Theme.Colors.onSurfaceVariant)
                    .lineLimit(3)
                
                // Actions
                HStack {
                    Spacer()
                    M3Button("Read", type: .text) {
                        // Action handled by NavigationLink
                    }
                }
            }
        }
    }
    
    func timeAgo(from date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}

struct ReportDetailView: View {
    let report: FishingReport
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text(report.region.uppercased())
                        .font(Theme.Typography.labelMedium)
                        .foregroundColor(Theme.Colors.primary)
                    Text(report.title)
                        .font(Theme.Typography.headlineMedium)
                        .foregroundColor(Theme.Colors.onSurface)
                    HStack {
                        Image(systemName: "person.circle")
                        Text(report.author)
                        Spacer()
                        Text(report.date.formatted(date: .long, time: .omitted))
                    }
                    .font(Theme.Typography.labelLarge)
                    .foregroundColor(Theme.Colors.onSurfaceVariant)
                }
                
                Divider()
                
                // Body
                Text(report.fullText)
                    .font(Theme.Typography.bodyLarge)
                    .foregroundColor(Theme.Colors.onSurface)
                    .lineSpacing(6)
            }
            .padding(24)
        }
        .background(Theme.Colors.background)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ReportsView()
}
