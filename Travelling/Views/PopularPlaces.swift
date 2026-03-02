//
//  PopularPlaces.swift
//  Travelling
//
//  Created by Pranjal Kuhikar on 01/02/26.
//

import SwiftUI

struct PopularPlaces: View {
    let destinations: [Destination]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text("Popular Places")
                    .font(.title)
                    .bold()
                Spacer()
                Button("View All") {
                    // Action to view all
                }
                .font(.subheadline)
                .foregroundColor(.blue)
            }
            .padding(.horizontal, 20)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20) {
                    ForEach(destinations) { destination in
                        DestinationCard(destination: destination)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

struct DestinationCard: View {
    let destination: Destination
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            AsyncImage(url: URL(string: destination.imageUrl)) { phase in
                switch phase {
                case .empty:
                    Color.gray.opacity(0.2)
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    Image(systemName: "photo")
                        .foregroundColor(.gray)
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 200, height: 250)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(destination.name)
                    .font(.headline)
                
                HStack {
                    Image(systemName: "mappin.circle")
                        .foregroundColor(.gray)
                    Text(destination.location)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                HStack {
                    Text("$\(destination.price)")
                        .font(.headline)
                        .foregroundColor(.black)
                    Text("/Person")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Spacer()
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                        Text(String(format: "%.1f", destination.rating))
                            .font(.caption)
                            .bold()
                    }
                }
            }
            .padding(.horizontal, 5)
        }
        .frame(width: 200)
    }
}

#Preview {
    PopularPlaces(destinations: Destination.samples)
}
