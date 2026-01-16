<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<!DOCTYPE html>
<html lang="ca">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="//netdna.bootstrapcdn.com/bootstrap/3.0.0/css/bootstrap.min.css">
        <title><spring:message code= "afegir.capçalera"/></title>
    </head>
    <body>
        <section>
            <div class="jumbotron">
                <div class="container">
                    <div class="pull-right" style="padding-right:50px">
                        <a href="?language=ca" >Català </a> |<a href="?language=en" > Anglès</a>
                    </div>
                    <h1> <spring:message code= "pokemons.titol"/> </h1>
                    <a href="<spring:url value="/pokemons/add" />" class="btn btn-default">
                        <span class="glyphicon-hand-right glyphicon"></span>
                        <spring:message code= "boto.afegir"/>
                    </a>
                    <br>
                </div>
            </div>
        </section>
        <section class="container">
            <c:forEach items="${pokemons}" var="pokemon">
                <div class="col-sm-6 col-md-3" style="padding-bottom: 15px">
                    <div class="thumbnail">
                        <div class="caption">
                            <h3>${pokemon.nom}</h3>
                            <p>${pokemon.descripcio}</p>
                            <p><a href=" <spring:url value= "/pokemons/pokemon?codi=${pokemon.id}" /> " 
                                  class="btn btn-primary">
                                    <span class="glyphicon-info-sign glyphicon"/></span> 
                                    <spring:message code= "boto.mesInfo"/>
                                </a>
                            </p>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </section>
    </body>
</html>