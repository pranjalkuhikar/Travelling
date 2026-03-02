//
//  HomeView.swift
//  Travelling
//
//  Created by Pranjal Kuhikar on 01/02/26.
//

import SwiftUI

struct HomeView: View {
    // In a production app, these might come from a ViewModel
    let userName = "Julia"
    let profileImageUrl = "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=900&auto=format&fit=crop&q=60"
    let popularDestinations = Destination.samples
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 25) {
                Header(userName: userName, profileImageUrl: profileImageUrl)
                
                Search()
                
                Popular()
                
                PopularPlaces(destinations: popularDestinations)
                
                Spacer()
            }
        }
        .background(Color.white)
    }
}

#Preview {
    HomeView()
}
