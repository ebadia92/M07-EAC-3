/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package cat.xtec.ioc.domain.repository;

import cat.xtec.ioc.domain.Pokemon;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 *
 * @author joel
 */
public interface PokemonRepository {
    List <Pokemon> getAllPokemons();
    Pokemon getPokemonById(String pokemonId);
    List<Pokemon> getPokemonsByTipus(String category);
    Set<Pokemon> getPokemonsByFilter(Map<String, List<String>> filterParams);
    void addPokemon(Pokemon pokemon);
}
