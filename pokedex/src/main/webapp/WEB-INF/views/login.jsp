<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
        <link
            rel="stylesheet"href="//netdna.bootstrapcdn.com/bootstrap/3.0.0/css/bootstrap.min.css">
        <title>Pokedex</title>
    </head>
    <body>
        <section>
            <div class="jumbotron">
                <div class="container">
                    <div class="pull-right" style="padding-right:50px">
                        <a href="?language=ca" >Català </a> |<a href="?language=en" > Anglès</a>
                    </div>
                    <h1><spring:message code= "autenticacio.titol"/></h1>
                    <a href="<spring:url value="/pokemons/all" />" class="btn btn-default">
                        <span class="glyphicon-hand-left glyphicon"></span>
                        <spring:message code= "boto.veureColleccio"/>
                    </a>
                </div>
            </div>
        </section>
        <div class="container">
            <div class="row">
                <div class="col-md-4 col-md-offset-4">
                    <div class="panel panel-default">
                        <div class="panel-heading">
                            <h3 class="panel-title"><spring:message code= "autenticacio.introduir"/></h3>
                        </div>
                        <div class="panel-body">
                            <c:if test="${not empty error}">
                                <div class="alert alert-danger">
                                    <spring:message code= "autenticacio.error"/>
                                </div>
                            </c:if>
                            <form action="<c:url value= "/j_spring_security_check"> </c:url>" method="post">
                                    <fieldset>
                                        <div class="form-group">
                                            <input class="form-control" placeholder="<spring:message code= "autenticacio.user"/>" name='j_username' type="text">
                                    </div>
                                    <div class="form-group">
                                        <input class="form-control" placeholder="<spring:message code= "autenticacio.password"/>" name='j_password' type="password">
                                    </div>
                                    <input class="btn btn-lg btn-success btn-block" type="submit" value="<spring:message code= "autenticacio.botoEntrar"/>">
                                </fieldset>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>