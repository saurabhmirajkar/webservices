//
//  Post.swift
//  Webservices
//
//  Created by Saurabh Mirajkar on 24/11/25.
//

import Foundation

struct Item: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String
}
