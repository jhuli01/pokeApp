//
//  PokemonTableViewCell.swift
//  pokeApp
//
//  Created by wilder trujillo on 2026/04/06.
//

import UIKit

class PokemonTableViewCell: UITableViewCell {
    
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var typeLabel: UILabel!
    @IBOutlet weak var hpLabel: UILabel!
    @IBOutlet weak var attackLabel: UILabel!
    @IBOutlet weak var defenseLabel: UILabel!
    
    func configure(with pokemon: Pokemon) {
        nameLabel.text = pokemon.name
        typeLabel.text = "Tipo: \(pokemon.type)"
        hpLabel.text = "HP: \(pokemon.hp)"
        attackLabel.text = "ATK: \(pokemon.attack)"
        defenseLabel.text = "DEF: \(pokemon.defense)"
    }
}
