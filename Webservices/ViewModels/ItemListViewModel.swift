//
//  PostViewModel.swift
//  Webservices
//
//  Created by Saurabh Mirajkar on 24/11/25.
//

import Foundation

@MainActor
class ItemListViewModel: ObservableObject {
    
    @Published var items: [Item] = []
    @Published var isLoading : Bool = false
    @Published var errorMessage : String?
    
    func loadItems()  {
    
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let data = try await MockAPIService.shared.fetchItems()
                self.items = data
            } catch {
                errorMessage = "Failed to load items."
            }
            isLoading = false
        }
    }
}
