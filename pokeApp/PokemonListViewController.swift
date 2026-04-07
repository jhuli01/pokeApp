//
//  PokemonListViewController.swift
//  pokeApp
//
//  Created by wilder trujillo on 2026/04/06.
//

import UIKit

class PokemonListViewController: UITableViewController {
    
    var pokemons: [Pokemon] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Cargar los pokemones
        pokemons = PokemonManager.shared.pokemons
        
        
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return pokemons.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "PokemonCell", for: indexPath) as? PokemonTableViewCell else {
            return UITableViewCell()
        }
        
        let pokemon = pokemons[indexPath.row]
        
        // Configurar la celda
        cell.configure(with: pokemon)
        
        return cell
    }


}
