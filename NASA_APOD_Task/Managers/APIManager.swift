//
//  APIManager.swift
//  NASA_APOD_Task
//
//  Created by Mac on 18/12/25.
//

import Foundation
import Alamofire

class APIManager{
    func fetchData(date : String?, completion : @escaping (Result<APODModel, Error>) -> Void){
        var urlString = "\(Constants.baseURL)?api_key=\(Constants.apiKey)"
        
        if let date = date{
            urlString += "&\(Constants.dateParam)=\(date)"
        }
        
        AF.request(urlString)
            .validate(statusCode: 200..<300)
            .responseDecodable(of: APODModel.self) { res in
                switch res.result{
                case.success(let data):
                    completion(.success(data))
                    
                case.failure(let error):
                    completion(.failure(error))
                }
            }
    }
}
