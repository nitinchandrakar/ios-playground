//
//  Books.swift
//  HPTrivia
//
//  Created by nitin chandrakar on 19/10/25.
//

struct Book: Codable, Identifiable{
    let id: Int
    let image: String
    let questions: [Question]
    var status: BookStatus
}

enum BookStatus: Codable  {
    case active, inactive, locked
}
