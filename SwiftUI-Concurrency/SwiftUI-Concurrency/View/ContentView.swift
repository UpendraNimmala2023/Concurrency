//
//  ContentView.swift
//  SwiftUI-Concurrency
//
//  Created by Upendra Nimmala on 8/11/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = UserViewModel()
    var body: some View {
        NavigationStack{
            List(viewModel.users) { user in
                VStack(alignment: .leading) {
                    Text(user.name)
                        .font(.headline)
                    Text(user.email)
                        .font(.subheadline)
                        .foregroundStyle(.gray)
                }
                
            }
        }
        .navigationTitle("User details")
        .task {
            await viewModel.fetchUsers()
        }
    }
}

#Preview {
    ContentView()
}
