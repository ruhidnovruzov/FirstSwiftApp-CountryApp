import SwiftUI

struct CountryDetailView: View {
    let country: Country

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Hero Image Section
                ZStack(alignment: .bottom) {
                    AsyncImage(url: URL(string: country.flags?.png ?? "")) { image in
                        image.resizable()
                            .scaledToFill()
                            .frame(height: 280)
                            .clipped()
                    } placeholder: {
                        Rectangle()
                            .fill(LinearGradient(
                                colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.3)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ))
                            .frame(height: 280)
                            .overlay(ProgressView())
                    }
                    
                    // Gradient Overlay
                    LinearGradient(
                        colors: [Color.clear, Color.black.opacity(0.7)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: 280)
                    
                    // Country Name
                    Text(country.name.common)
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.bottom, 30)
                        .shadow(radius: 10)
                }
                
                // Info Cards Section
                VStack(spacing: 16) {
                    if let capital = country.capital?.first, !capital.isEmpty {
                        InfoCard(icon: "building.2", title: "Paytaxt", value: capital, color: .blue)
                    }
                    
                    if let region = country.region, !region.isEmpty {
                        InfoCard(icon: "globe", title: "Region", value: region, color: .green)
                    }
                    
                    if let sub = country.subregion, !sub.isEmpty {
                        InfoCard(icon: "map", title: "Alt region", value: sub, color: .orange)
                    }
                    
                    if let pop = country.population, pop > 0 {
                        InfoCard(icon: "person.3", title: "Əhali",
                                value: formatPopulation(pop), color: .purple)
                    }
                    
                    if let languages = country.languages, !languages.isEmpty {
                        let lang = languages.values.joined(separator: ", ")
                        if !lang.isEmpty {
                            InfoCard(icon: "text.bubble", title: "Dillər", value: lang, color: .pink)
                        }
                    }
                    
                    if let currencies = country.currencies, !currencies.isEmpty,
                       let curr = currencies.values.first {
                        let name = curr.name ?? "N/A"
                        let symbol = curr.symbol ?? ""
                        let currencyText = symbol.isEmpty ? name : "\(name) (\(symbol))"
                        InfoCard(icon: "dollarsign.circle", title: "Valyuta",
                                value: currencyText, color: .yellow)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 20)
                .padding(.bottom, 30)
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func formatPopulation(_ pop: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return formatter.string(from: NSNumber(value: pop)) ?? "\(pop)"
    }
}

struct InfoCard: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            // Icon Circle
            ZStack {
                Circle()
                    .fill(color.opacity(0.15))
                    .frame(width: 50, height: 50)
                
                if let _ = UIImage(systemName: icon) {
                    Image(systemName: icon)
                        .font(.system(size: 22))
                        .foregroundColor(color)
                } else {
                    // Fallback icon
                    Image(systemName: "info.circle")
                        .font(.system(size: 22))
                        .foregroundColor(color)
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text(value)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.primary)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            
            Spacer(minLength: 0)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(uiColor: .systemBackground))
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        )
    }
}
