/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package cat.xtec.ioc.service.impl;

import cat.xtec.ioc.domain.Pokemon;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import cat.xtec.ioc.service.PokemonService;
import cat.xtec.ioc.domain.repository.PokemonRepository;

/**
 *
 * @author joel
 */
@Service
public class PokemonServiceImpl implements PokemonService {

    @Autowired
    private PokemonRepository pokemonRepository;

    @Override
    public List<Pokemon> getAllPokemons() {
        return pokemonRepository.getAllPokemons();
    }

    @Override
    public Pokemon getPokemonById(String pokemonID) {
        return pokemonRepository.getPokemonById(pokemonID);
    }

    @Override
    public List<Pokemon> getPokemonsByTipus(String category) {
        return pokemonRepository.getPokemonsByTipus(category);
    }

    @Override
    public Set<Pokemon> getPokemonsByFilter(Map<String, List<String>> filterParams) {
        return pokemonRepository.getPokemonsByFilter(filterParams);
    }

    @Override
    public void addPokemon(Pokemon pokemon) {
        pokemonRepository.addPokemon(pokemon);
    }

}
