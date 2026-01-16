<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<!DOCTYPE html>
<html lang="ca">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="//netdna.bootstrapcdn.com/bootstrap/3.0.0/css/bootstrap.min.css">
        <title><spring:message code= "index.capçalera"/></title>
    </head>
    <body>
        <section>
            <div class="jumbotron">
                <div class="container">
                    <h1> <spring:message code= "index.titol"/> </h1>
                    <p> <spring:message code= "index.subtitol"/> </p>
                    <div class="pull-right" style="padding-right:50px">
                        <a href="?language=ca" >Català </a> |<a href="?language=en" > Anglès</a>
                    </div>
                    <a href="<spring:url value="/pokemons/all" />" class="btn btn-default">
                        <span class="glyphicon-hand-right glyphicon"></span>
                        <spring:message code= "boto.veureColleccio"/>
                    </a>
                    <br>
                    <a href="<spring:url value="/login" />" class="btn btn-default">
                        <span class="glyphicon-user glyphicon"></span>
                        <spring:message code= "boto.autenticarse"/>
                    </a>
                </div>
            </div>
        </section>
    </body>
</html>