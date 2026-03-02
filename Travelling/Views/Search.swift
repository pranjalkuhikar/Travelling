//
//  Search.swift
//  Travelling
//
//  Created by Pranjal Kuhikar on 01/02/26.
//

import SwiftUI

struct Search: View {
    @State private var searchText: String = ""
    
    var body: some View {
        HStack(spacing: 15) {
            HStack {
                TextField("Discover places to visit", text: $searchText)
                    .padding(.vertical, 15)
                    .padding(.horizontal, 20)
            }
            .background(Color(.systemGray6))
            .cornerRadius(15)
            
            Button(action: {
                // Perform search action
                print("Searching for: \(searchText)")
            }) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                    .padding(15)
                    .background(Color.black)
                    .cornerRadius(15)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
    }
}

#Preview {
    Search()
}
