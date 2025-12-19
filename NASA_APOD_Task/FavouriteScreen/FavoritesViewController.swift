//
//  FavoritesViewController.swift
//  NASA_APOD_Task
//
//  Created by Mac on 18/12/25.
//

import UIKit

class FavoritesViewController: UIViewController {

    @IBOutlet weak var FavTableView: UITableView!

    private let favKey = "favorite_apod_dates"
    private var favorites: [String] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        setupTableView()
        loadFavorites()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadFavorites()
        FavTableView.reloadData()
    }

    func setupUI() {
        title = "Favorites"
    }

    func setupTableView() {
        FavTableView.delegate = self
        FavTableView.dataSource = self
        FavTableView.tableFooterView = UIView()
    }

    func loadFavorites() {
        favorites = UserDefaults.standard.stringArray(forKey: favKey) ?? []
    }
}

extension FavoritesViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return favorites.count
    }

    func tableView(_ tableView: UITableView,cellForRowAt indexPath: IndexPath) -> UITableViewCell {
let cell = tableView.dequeueReusableCell(withIdentifier: "FavoriteCell",for: indexPath)

        let date = favorites[indexPath.row]
        cell.textLabel?.text = "APOD - \(date)"
        cell.detailTextLabel?.text = "Tap to view"
        cell.accessoryType = .disclosureIndicator

        return cell
    }
}

extension FavoritesViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView,didSelectRowAt indexPath: IndexPath) {tableView.deselectRow(at: indexPath, animated: true)
        let selectedDate = favorites[indexPath.row]
        let vc = storyboard?.instantiateViewController(withIdentifier: "HomeViewController") as! HomeViewController

        vc.selectedDateFromFav = selectedDate
        
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension FavoritesViewController {
    func stringToDate(_ dateString: String) -> Date {
        let formatter = DateFormatter()
        formatter.dateFormat = Constants.defaultDateFormat

        return formatter.date(from: dateString) ?? Date()
    }
}
