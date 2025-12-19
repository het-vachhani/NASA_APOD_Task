//
//  APODViewModel.swift
//  NASA_APOD_Task
//
//  Created by Mac on 18/12/25.
//

import Foundation

class APODViewModel{
    let services = APIManager()
    var apod : APODModel?
    var onSuccess: (() -> Void)?
    var onError: ((String) -> Void)?
    
    func apodFetch(date : String?){
        services.fetchData(date: date) { [weak self] result in
            DispatchQueue.main.async {
                switch result{
                case.success(let data):
                    self?.apod = data
                    self?.onSuccess?()
                    
                case.failure(let error):
                    self?.onError?("SOmething went wrong")
                }
            }
        }
    }
}
