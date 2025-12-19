//
//  HomeViewController.swift
//  NASA_APOD_Task
//
//  Created by Mac on 18/12/25.
//

import UIKit

class HomeViewController: UIViewController {
    
    @IBOutlet weak var dateSelector: UIDatePicker!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var apodImg: TappableImageView!
    @IBOutlet weak var apodDescription: UILabel!
    @IBOutlet weak var favBtn: UIButton!
    
    let viewModel = APODViewModel()
    let favKey = "favorite_apod_dates"
    var selectedDateFromFav: String?


    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        bindView()
        setupTap()
        usingDate()
    }
    
    func usingDate(){
        if let date = selectedDateFromFav {
            viewModel.apodFetch(date: date)
        } else {
            fetchTodayAPOD()
        }
    }
    
    func setupUI() {
        dateSelector.datePickerMode = .date
        dateSelector.maximumDate = Date()
        
        let formatter = DateFormatter()
        formatter.dateFormat = Constants.defaultDateFormat
        dateSelector.minimumDate = formatter.date(from: "1995-06-16")
        
        apodImg.layer.cornerRadius = 16
        apodImg.clipsToBounds = true
        apodImg.contentMode = .scaleAspectFill
        
        favBtn.tintColor = .systemRed
        favBtn.setImage(UIImage(systemName: "heart"), for: .normal)
    }

    func bindView() {
        viewModel.onSuccess = { [weak self] in
            self?.updateUI()
        }
        
        viewModel.onError = { [weak self] message in
            self?.showAlert(message: message)
        }
    }

    func fetchTodayAPOD() {
        viewModel.apodFetch(date: nil)
    }
    
    func updateUI() {
        guard let apod = viewModel.apod else { return }
        
        titleLbl.text = apod.title
        apodDescription.text = apod.explanation
        
        let imageUrl = apod.hdurl ?? apod.url
        loadImage(from: imageUrl)
        
        updateFavButton(isFav: isFavorite(date: apod.date))
    }
    
    // MARK: - Load Image
    func loadImage(from urlString: String) {
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data else { return }
            
            DispatchQueue.main.async {
                self.apodImg.image = UIImage(data: data)
            }
        }.resume()
    }
    
    func setupTap() {
        apodImg.onTap = { [weak self] in
            self?.openFullScreen()
        }
    }
    
    func openFullScreen() {
        
        guard let image = apodImg.image else { return }
        
        let vc = storyboard?.instantiateViewController(withIdentifier: "ImageDetailViewController") as! ImageDetailViewController
        
        vc.image = image
        vc.modalPresentationStyle = .fullScreen
        
        navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func datePickerTapped(_ sender: UIDatePicker) {
        
        let formatter = DateFormatter()
        formatter.dateFormat = Constants.defaultDateFormat
        
        let selectedDate = formatter.string(from: sender.date)
        viewModel.apodFetch(date: selectedDate)
    }

    @IBAction func favBtnTapped(_ sender: UIButton) {
        
        guard let apod = viewModel.apod else { return }
        
        var favorites = getFavorites()
        
        if favorites.contains(apod.date) {
            favorites.removeAll { $0 == apod.date }
            updateFavButton(isFav: false)
        } else {
            favorites.append(apod.date)
            updateFavButton(isFav: true)
        }
        saveFavorites(favorites)
    }
    
    func getFavorites() -> [String] {
        return UserDefaults.standard.stringArray(forKey: favKey) ?? []
    }
    
    func saveFavorites(_ favs: [String]) {
        UserDefaults.standard.set(favs, forKey: favKey)
    }
    
    func isFavorite(date: String) -> Bool {
        return getFavorites().contains(date)
    }
    
    func updateFavButton(isFav: Bool) {
        let imageName = isFav ? "heart.fill" : "heart"
        favBtn.setImage(UIImage(systemName: imageName), for: .normal)
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(
            title: "Error",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
