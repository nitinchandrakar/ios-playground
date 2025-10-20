//
//  Qu.swift
//  HPTrivia
//
//  Created by nitin chandrakar on 19/10/25.
//

struct Question: Codable{
    let id:Int
    let question:String
    let answer:String
    let wrong:[String]
    let book:Int
    let hint:String
}
