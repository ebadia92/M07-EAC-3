<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
        <link rel="stylesheet" href="//netdna.bootstrapcdn.com/bootstrap/3.0.0/css/bootstrap.min.css">
        <title><spring:message code= "afegir.capçalera"/></title>
    </head>
    <body>
        <section>
            <div class="jumbotron">
                <div class="container">
                    <h1><spring:message code= "afegir.capçalera"/></h1>
                    <a href="<spring:url value="/pokemons/all" />" class="btn btn-default">
                        <span class="glyphicon-hand-left glyphicon"></span>
                        <spring:message code= "boto.veureColleccio"/>
                    </a>
                    <br>
                    <a href="<c:url value="/j_spring_security_logout" />" class="btn btn-default">
                        <span class="glyphicon-off glyphicon"></span>
                        <spring:message code= "boto.sortir"/>
                    </a>
                    <div class="pull-right" style="padding-right:50px">
                        <a href="?language=ca" >Català </a> |<a href="?language=en" > Anglès</a>
                    </div>
                </div>
            </div>
        </section>
        <section class="container">
            <form:form modelAttribute="newPokemon" class="form-horizontal">
                <fieldset>
                    <legend><spring:message code= "afegir.capçalera"/></legend>
                    <div class="form-group">
                        <label class="control-label col-lg-2 col-lg-2" for="id"><spring:message code= "pokemonId.label"/></label>
                        <div class="col-lg-10">
                            <form:input id="id" path="id"
                                        type="text" class="form:input-large"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="control-label col-lg-2 col-lg-2" for="nom"><spring:message code= "name.label"/></label>
                        <div class="col-lg-10">
                            <form:input id="nom" path="nom" type="text" class="form:input-large"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="control-label col-lg-2 col-lg-2" for="price"><spring:message code= "generation.label"/></label>
                        <div class="col-lg-10">
                            <form:input id="generacio" path="generacio" type="text" class="form:input-large"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="control-label col-lg -2 col-lg-2" for="category"><spring:message code= "type.label"/></label>
                        <div class="col-lg-10">
                            <form:input id="tipus" path="tipus" type="text" class="form:input-large"/>
                        </div>
                    </div>                        
                    <div class="form-group">
                        <label class="control-label col-lg-2"
                               for="description"><spring:message code= "description.label"/></label>
                        <div class="col-lg-10">
                            <form:textarea id="descripcio" path="descripcio" rows ="2"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="col-lg-offset -2 col-lg-10">
                            <input type="submit" id="btnAdd" class="btn btn-primary"
                                   value ="<spring:message code= "boto.afegir"/>"/>
                        </div>
                    </div>
                </fieldset>
            </form:form>
        </section>
    </body>
</html>