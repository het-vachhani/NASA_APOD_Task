//
//  APODModel.swift
//  NASA_APOD_Task
//
//  Created by Mac on 18/12/25.
//

import Foundation

struct APODModel : Codable{
    let title : String
    let explanation: String
    let date: String
    let mediaType: String
    let url: String
    let hdurl: String?
    let copyright: String?
    
    enum CodingKeys:String, CodingKey {
        case title
        case explanation
        case date
        case mediaType = "media_type"
        case url
        case hdurl
        case copyright
    }
}
