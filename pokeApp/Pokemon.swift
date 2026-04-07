//
//  Pokemon.swift
//  pokeApp
//
//

import Foundation

class Pokemon: Codable {
    var id: Int
    var name : String
    var type: String
    var hp : Int
    var attack : Int
    var defense : Int
    
    init(id: Int, name: String, type: String, hp: Int, attack: Int, defense: Int) {
        self.id = id
        self.name = name
        self.type = type
        self.hp = hp
        self.attack = attack
        self.defense = defense
    }
}

class PokemonManager {
    static let shared = PokemonManager()
    var pokemons: [Pokemon]
    
    private init() {
        pokemons = [
            Pokemon(id: 1, name: "Bulbasaur", type: "Planta", hp: 45, attack: 49, defense: 49),
            Pokemon(id: 2, name: "Charmander", type: "Fuego", hp: 39, attack: 52, defense: 43),
            Pokemon(id: 3, name: "Squirtle", type: "Agua", hp: 44, attack: 44, defense: 65),
        ]
    }
}
