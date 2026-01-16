<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
        <link rel="stylesheet" href="//netdna.bootstrapcdn.com/bootstrap/3.0.0/css/bootstrap.min.css">
        <title><spring:message code= "pokemon.titol"/></title>
    </head>
    <body>
        <section>
            <div class="jumbotron">
                <div class="container">
                    <h1>Pokémon</h1>
                    <a href="<spring:url value="/pokemons/all" />" class="btn btn-default">
                        <span class="glyphicon-hand-left glyphicon"></span>
                        <spring:message code= "boto.veureColleccio"/>
                    </a>
                </div>
            </div>
        </section>
        <section class="container">
            <div class="row">
                <div class="col-md-5">
                    <h3>${pokemon.nom}</h3>
                    <p>${pokemon.descripcio}</p>
                    <p>
                        <strong><spring:message code= "pokemonId.label"/></strong>: ${pokemon.id}
                    </p>
                    <p>
                        <strong><spring:message code= "generation.label"/></strong>: ${pokemon.generacio}
                    </p>
                    <p>
                        <strong><spring:message code= "type.label"/></strong>: ${pokemon.tipus}
                    </p>
                </div>
            </div>
        </section>
    </body>
</html>