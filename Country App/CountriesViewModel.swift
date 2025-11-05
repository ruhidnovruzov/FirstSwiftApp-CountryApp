import Foundation
import Combine

@MainActor
class CountriesViewModel: ObservableObject {
    @Published var countries: [Country] = []
    @Published var searchText = ""
    @Published var displayedCountries: [Country] = []

    private let pageSize = 20
    private var currentPage = 0

    init() {
        Task { await fetchCountries() }
    }

    func fetchCountries() async {
        guard let url = URL(string: "https://restcountries.com/v3.1/all?fields=name,capital,flags,region,subregion,population,languages,currencies") else { return }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoded = try JSONDecoder().decode([Country].self, from: data)
            countries = decoded.sorted { $0.name.common < $1.name.common }
            loadNextPage()
        } catch {
            print("❌ Fetch error:", error)
        }
    }

    func loadNextPage() {
        let start = currentPage * pageSize
        let end = min(start + pageSize, countries.count)
        guard start < end else { return }
        displayedCountries.append(contentsOf: countries[start..<end])
        currentPage += 1
    }

    var filteredCountries: [Country] {
        if searchText.isEmpty {
            return displayedCountries
        } else {
            return displayedCountries.filter {
                $0.name.common.lowercased().contains(searchText.lowercased())
            }
        }
    }
}
