/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package cat.xtec.ioc.controller;

import cat.xtec.ioc.domain.Pokemon;
import org.springframework.beans.factory.annotation.Autowired;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.MatrixVariable;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import cat.xtec.ioc.service.PokemonService;

/**
 *
 * @author joel
 */
@Controller
@RequestMapping("/pokemons")
public class PokemonController {

    @Autowired
    private PokemonService pokemonService;

    @RequestMapping("/all")
    public ModelAndView allPokemons(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        ModelAndView modelview = new ModelAndView("pokemons");
        modelview.getModelMap().addAttribute("pokemons", pokemonService.getAllPokemons());
        return modelview;
    }

    @RequestMapping("/{tipus}")
    public ModelAndView getPokemonsByTipus(@PathVariable("tipus") String pokemonCategory, HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        ModelAndView modelview = new ModelAndView("pokemons");
        modelview.getModelMap().addAttribute("pokemons", pokemonService.getPokemonsByTipus(pokemonCategory));
        return modelview;
    }

    @RequestMapping("/filter/{ByCriteria}")
    public ModelAndView getPokemonsByFilter(@MatrixVariable(pathVar = "ByCriteria") Map<String, List<String>> filterParams,
            HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ModelAndView modelview = new ModelAndView("pokemons");
        modelview.getModelMap().addAttribute("pokemons",
                pokemonService.getPokemonsByFilter(filterParams));
        return modelview;
    }

    @RequestMapping("/pokemon")
    public ModelAndView getPokemonById(@RequestParam("codi") String pokemonId, HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ModelAndView modelview = new ModelAndView("pokemon");
        modelview.getModelMap().addAttribute("pokemon", pokemonService.getPokemonById(pokemonId));
        return modelview;
    }

    @RequestMapping(value = "/add", method = RequestMethod.GET)
    public ModelAndView getAddNewPokemonForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ModelAndView modelview = new ModelAndView("afegirPokemon");
        Pokemon newPokemon = new Pokemon();
        modelview.getModelMap().addAttribute("newPokemon", newPokemon);
        return modelview;
    }

    @RequestMapping(value = "/add", method = RequestMethod.POST)
    public String processAddNewPokemonForm(@ModelAttribute("newPokemon") Pokemon newPokemonToAdd) {
        pokemonService.addPokemon(newPokemonToAdd);
        return "redirect:/pokemons/all";
    }

}
