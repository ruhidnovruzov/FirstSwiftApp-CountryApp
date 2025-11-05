import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CountriesViewModel()

    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient
                LinearGradient(
                    colors: [Color.blue.opacity(0.05), Color.purple.opacity(0.05)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(viewModel.filteredCountries) { country in
                            NavigationLink(destination: CountryDetailView(country: country)) {
                                CountryCard(country: country)
                            }
                            .buttonStyle(PlainButtonStyle())
                            .onAppear {
                                if country.id == viewModel.displayedCountries.last?.id {
                                    viewModel.loadNextPage()
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                    .padding(.bottom, 20)
                }
            }
            .searchable(text: $viewModel.searchText, prompt: "Ölkə axtar...")
            .navigationTitle("Ölkələr 🌍")
        }
    }
}

struct CountryCard: View {
    let country: Country
    
    var body: some View {
        HStack(spacing: 16) {
            // Flag with shadow
            AsyncImage(url: URL(string: country.flags?.png ?? "")) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 70, height: 50)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
            } placeholder: {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.gray.opacity(0.2))
                    .frame(width: 70, height: 50)
                    .overlay(ProgressView())
            }
            
            // Country Info
            VStack(alignment: .leading, spacing: 6) {
                Text(country.name.common)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.primary)
                    .lineLimit(1)
                
                HStack(spacing: 8) {
                    if let capital = country.capital?.first {
                        HStack(spacing: 4) {
                            Image(systemName: "building.2.fill")
                                .font(.system(size: 12))
                                .foregroundColor(.blue)
                            Text(capital)
                                .font(.system(size: 14))
                                .foregroundColor(.secondary)
                                .lineLimit(1)
                        }
                    }
                    
                    if let region = country.region {
                        HStack(spacing: 4) {
                            Image(systemName: "globe")
                                .font(.system(size: 12))
                                .foregroundColor(.green)
                            Text(region)
                                .font(.system(size: 14))
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            
            Spacer()
            
            // Arrow
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.gray.opacity(0.4))
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(uiColor: .systemBackground))
                .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 3)
        )
    }
}
