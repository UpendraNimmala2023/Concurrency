//
//  User.swift
//  SwiftUI-Concurrency
//
//  Created by Upendra Nimmala on 8/11/26.
//
//Codable is used to convert Swift objects to JSON and JSON back to Swift objects. Think of it like a translator between your Swift model and data from an API.
//”Identifiable is a Swift protocol that gives each instance a unique identity through an id property. It can be used anywhere in Swift where objects need a stable identity. SwiftUI commonly uses this protocol in List and ForEach to identify items and efficiently update the UI, but the protocol itself is part of Swift and is not limited to SwiftUI.”

struct User: Codable, Identifiable {
    let id: Int
    let name: String
    let email: String
}
