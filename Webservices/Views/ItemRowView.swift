//
//  ItemRowView.swift
//  Webservices
//
//  Created by Saurabh Mirajkar on 24/11/25.
//

import SwiftUI


struct ItemRowView: View {
    let item: Item
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(item.title)
                .font(.headline)
            Text(item.description)
                .font(.subheadline)
                .foregroundColor(.gray)
            
        }
        .padding(.vertical, 8)
    }
}
