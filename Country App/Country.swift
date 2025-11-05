import Foundation

struct Country: Identifiable, Codable {
    var id: String { name.common }  // ölkə adı unikal olur
    
    let name: Name
    let capital: [String]?
    let flags: Flags?
    let region: String?
    let subregion: String?
    let population: Int?
    let languages: [String: String]?
    let currencies: [String: CurrencyInfo]?
    
    struct Name: Codable {
        let common: String
        let official: String
    }

    struct Flags: Codable {
        let png: String?
        let svg: String?
    }

    struct CurrencyInfo: Codable {
        let name: String?
        let symbol: String?
    }
}
