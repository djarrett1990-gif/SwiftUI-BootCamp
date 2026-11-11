//
//  Meeting5.swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/9/26.
//

import Foundation
import SwiftUI

// Codable Structs practice
struct nameAge{
    var first: String
    var last: String
    var age: Int
}

struct identity{
    var id: Int
    var name: String
    var category: String
    var rating: Int
    var address: [String: String]
    var isOpen: Bool
}

struct Acustomer{
    var id: Int
    var name: String
    var email: Int
}

struct item{
    var product: Int
    var name: String
    var quantity: Int
    var price: Double
}
struct Purchase{
    var orderId: Int
    var customers: [Acustomer]
    var items: [item]
    var totalAmount: Double
}


// JSON decoding practice
// Define the JSON

let json = """
{
  "orderId": 8765,
  "customer": {
    "id": 301,
    "name": "Jordan Lee",
    "email": "jordan@example.com"
  },
  "items": [
    {
      "productId": 1001,
      "name": "Notebook",
      "quantity": 2,
      "price": 5.99
    },
    {
      "productId": 1002,
      "name": "Pen Set",
      "quantity": 1,
      "price": 9.49
    }
  ],
  "totalAmount": 21.47
}
"""

// Create your structs here
// (Hint: you'll need at least three: Order, Customer, and Item)
struct Customer: Codable{
    var id: Int
    var name: String
    var email: String
}
struct Item: Codable{
    var productId: Int
    var name: String
    var quantity: Int
    var price: Double
}
struct Order: Codable{
    var orderId: Int
    var customer: Customer
    var items: [Item]
    var totalAmount: Double
}


func decode() {
    let jsonData = json.data(using: .utf8)!
    
    // Decode the JSON data
    let decoder = JSONDecoder()
    let order = try! decoder.decode(Order.self, from: jsonData)
    // Print the decoded object
    print(order.orderId)
}

struct Meeting5View: View{
    var body: some View{
        VStack{
            Button("decode"){
                decode()
            }
        }
    }
}

struct Meeting5_Preivew: PreviewProvider{
    static var previews: some View{
        Meeting5View()
    }
}
