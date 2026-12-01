<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="model.Projeto" %>

<%
    Projeto projeto = (Projeto) request.getAttribute("projeto");
%>

<jsp:include page="header.jsp"/>

<div class="container">

    <h1>Editar Projeto</h1>

    <div class="card">

        <div class="card-body">

            <h2>Alterar projeto</h2>

            <% if (projeto != null) { %>

                <form action="editarProjeto" method="post">

                    <input
                        type="hidden"
                        name="id"
                        value="<%= projeto.getId() %>">

                    <div class="mb-3">

                        <label for="titulo" class="form-label">
                            Título do projeto
                        </label>

                        <input
                            type="text"
                            class="form-control"
                            id="titulo"
                            name="titulo"
                            value="<%= projeto.getTitulo() %>"
                            required>

                    </div>

                    <div class="mb-4">

                        <label for="descricao" class="form-label">
                            Descrição
                        </label>

                        <textarea
                            class="form-control"
                            id="descricao"
                            name="descricao"
                            rows="7"
                            required><%= projeto.getDescricao() %></textarea>

                    </div>

                    <div class="d-flex gap-2">

                        <button
                            type="submit"
                            class="btn btn-primary">
                            Salvar alterações
                        </button>

                        <a
                            href="listaProjeto"
                            class="btn btn-secondary">
                            Cancelar
                        </a>

                    </div>

                </form>

            <% } else { %>

                <div class="alert alert-danger">
                    Não foi possível encontrar este projeto.
                </div>

                <a
                    href="listaProjeto"
                    class="btn btn-secondary">
                    Voltar para projetos
                </a>

            <% } %>

        </div>

    </div>

</div>

<jsp:include page="footer.jsp"/>