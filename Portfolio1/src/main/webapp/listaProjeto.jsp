<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="model.Projeto" %>

<jsp:include page="header.jsp"/>

<div class="container">

    <h1>Meus Projetos</h1>

    <p>
        Aqui estão os projetos cadastrados no site.
    </p>

    <div class="text-center mb-4">

        <a href="cadastroProjeto" class="btn btn-primary">
            + Inserir novo projeto
        </a>

    </div>

    <%
        List<Projeto> projetos =
            (List<Projeto>) request.getAttribute("projetos");
    %>

    <% if (projetos == null || projetos.isEmpty()) { %>

        <div class="alert alert-info">
            Ainda não existem projetos cadastrados.
        </div>

    <% } else { %>

        <div class="row">

            <% for (Projeto projeto : projetos) { %>

                <div class="col-md-6 mb-4">

                    <div class="card h-100">

                        <div class="card-body">

                            <h2 class="card-title">
                                <%= projeto.getTitulo() %>
                            </h2>

                            <p class="card-text">
                                <%= projeto.getDescricao() %>
                            </p>

                            <div class="mt-3">

                                <a
                                    href="editarProjeto?id=<%= projeto.getId() %>"
                                    class="btn btn-secondary">
                                    Editar
                                </a>

                            </div>

                        </div>

                    </div>

                </div>

            <% } %>

        </div>

    <% } %>

</div>

<jsp:include page="footer.jsp"/>