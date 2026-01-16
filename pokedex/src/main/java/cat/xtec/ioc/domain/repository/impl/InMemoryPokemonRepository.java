/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package cat.xtec.ioc.domain.repository.impl;

import cat.xtec.ioc.domain.Pokemon;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.springframework.stereotype.Repository;
import cat.xtec.ioc.domain.repository.PokemonRepository;

/**
 *
 * @author joel
 */
@Repository
public class InMemoryPokemonRepository implements PokemonRepository {

    private List<Pokemon> listOfPokemons = new ArrayList<Pokemon>();

    public InMemoryPokemonRepository() {

        Pokemon pikachu = new Pokemon("P01", "Pikachu", "1a", "Pokémon ratolí", "Elèctric");
        
        Pokemon rayquaza = new Pokemon("P02", "Rayquaza", "3a", "Pokemon d'alts cels", "Drac");
        
        Pokemon ralts = new Pokemon("P03", "Ralts", "3a", "Pokemon de sentiments", "Psíquic");
        
        listOfPokemons.add(pikachu);
        listOfPokemons.add(rayquaza);
        listOfPokemons.add(ralts);
    }

    public List<Pokemon> getAllPokemons() {
        return listOfPokemons;
    }

    @Override
    public Pokemon getPokemonById(String pokemonId) {
        Pokemon pokemonById = null;
        for (Pokemon pokemon : listOfPokemons) {
            if (pokemon != null && pokemon.getId() != null && pokemon.getId().equals(pokemonId)) {
                pokemonById = pokemon;
                break;
            }
        }
        if (pokemonById == null) {
            throw new IllegalArgumentException("No s’han trobat pokemons amb el codi: " + pokemonId);
        }
        return pokemonById;
    }

    @Override
    public List<Pokemon> getPokemonsByTipus(String category) {
        List<Pokemon> pokemonsByTipus = new ArrayList<Pokemon>();
        for (Pokemon pokemon : listOfPokemons) {
            if (category.equalsIgnoreCase(pokemon.getTipus())) {
                pokemonsByTipus.add(pokemon);
            }
        }
        return pokemonsByTipus;
    }

    @Override
    public Set<Pokemon> getPokemonsByFilter(Map<String, List<String>> filterParams) {
        Set<Pokemon> pokemonsByColor = new HashSet<Pokemon>();
        Set<Pokemon> pokemonsInStockRange = new HashSet<Pokemon>();
        Set<String> criterias = filterParams.keySet();
        long minStock = 0;
        long maxStock = 0;
        if (criterias.contains("generacio")) {
            for (String colorName : filterParams.get("generacio")) {
                for (Pokemon pokemon : listOfPokemons) {
                    if (colorName.equalsIgnoreCase(pokemon.getGeneracio())) {
                        pokemonsByColor.add(pokemon);
                    }
                }
            }
        }
        pokemonsInStockRange.retainAll(pokemonsByColor);
        return pokemonsInStockRange;
    }

    @Override
    public void addPokemon(Pokemon pokemon) {
            listOfPokemons.add(pokemon);
    }
}
