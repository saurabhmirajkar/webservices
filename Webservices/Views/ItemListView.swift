//
//  ItemListView.swift
//  Webservices
//
//  Created by Saurabh Mirajkar on 24/11/25.
//

import SwiftUI

struct ItemListView: View {
    
    @StateObject private var viewModel = ItemListViewModel()
    
    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                } else {
                    List(viewModel.items) { item in
                            ItemRowView(item: item)
                    }
                }
            }
            .navigationTitle("Items")
        }
        .onAppear {
            viewModel.loadItems()
        }
    }
}

struct ItemListView_Previews: PreviewProvider {
    static var previews: some View {
        let mockVM = ItemListViewModel()
        mockVM.items = [
            Item(id: 1, title: "Preview Item 1", description: "Description 1"),
            Item(id: 2, title: "Preview Item 2", description: "Description 2")
        ]
        
        return ItemListView()
            .environmentObject(mockVM)
    }
}
