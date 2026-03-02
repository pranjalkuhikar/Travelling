//
//  Destination.swift
//  Travelling
//
//  Created by Pranjal Kuhikar on 01/02/26.
//

import Foundation

struct Destination: Identifiable {
    let id = UUID()
    let name: String
    let location: String
    let imageUrl: String
    let rating: Double
    let price: Int
}

extension Destination {
    static let samples = [
        Destination(name: "Mount Fuji", location: "Tokyo, Japan", imageUrl: "https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?w=800&auto=format&fit=crop&q=60", rating: 4.8, price: 250),
        Destination(name: "Swiss Alps", location: "Switzerland", imageUrl: "https://images.unsplash.com/photo-1531210483974-4f8c1f33fd35?w=800&auto=format&fit=crop&q=60", rating: 4.9, price: 320)
    ]
}
