//
//  UsrViewModel.swift
//  SwiftUI-Concurrency
//
//  Created by Upendra Nimmala on 8/11/26.
//
import Foundation
import SwiftUI
import Combine


//”@MainActor ensures that all UI-related updates happen on the main thread.”
/*
 class
 Why are we using a class and not a struct?
 Because the ViewModel is shared between SwiftUI and the View.
 It stores state that changes over time.
 /////
 ObservableObject
 This tells SwiftUI: “Watch this object.”

 If something inside it changes, SwiftUI should refresh the UI automatically.
 
 Let’s understand @Published : “Whenever users changes, notify SwiftUI  framework so it refreshes the UI.”
  Because users is marked with @Published, SwiftUI gets notified automatically.
 when [User] array has values from response.
 without @published
 The data changes inside the ViewModel, but SwiftUI doesn’t know about it.
 Result: ❌ The screen doesn’t refresh.
 With @Published : SwiftUI is notified immediately. ✅ The List updates automatically.
 “@Published is a property wrapper used inside an ObservableObject. Whenever the property’s value changes, it automatically notifies SwiftUI so the affected views refresh.”
 */
@MainActor
class UserViewModel: ObservableObject {
    @Published var users: [User] = []
    private let userService = UserService()
    func fetchUsers() async {
        do {
            users = try await userService.getUserService()
        }catch {
            print(error.localizedDescription)
        }
    }
}
