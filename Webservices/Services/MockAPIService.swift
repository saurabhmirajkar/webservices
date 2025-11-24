//
//  APIService.swift
//  Webservices
//
//  Created by Saurabh Mirajkar on 24/11/25.
//

import Foundation

class MockAPIService {
    static var shared = MockAPIService()
    
    private init() {}
    
    func fetchItems() async throws -> [Item] {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        let mockData: [Item] = [
            Item(id: 1, title: "Red Apple", description: "Red in color"),
            Item(id: 2, title: "Green Apple", description: "Green in color"),
            Item(id: 3, title: "Orange Apple", description: "Orange in color")
        ]
        
        return mockData
    }
}
