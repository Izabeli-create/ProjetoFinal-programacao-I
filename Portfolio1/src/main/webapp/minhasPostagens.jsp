<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>

<jsp:include page="header.jsp"/>

<div class="container">

    <h1>Minhas Postagens</h1>

    <p>
        Aqui ficam as publicações que você criou.
    </p>

    <%
        List<Postagem> postagens =
            (List<Postagem>) request.getAttribute("postagens");
    %>

    <% if (postagens == null || postagens.isEmpty()) { %>

        <div class="alert alert-info">
            Você ainda não possui nenhuma postagem.
        </div>

        <div class="text-center mt-4">
            <a href="novaPostagem" class="btn btn-primary">
                Criar nova postagem
            </a>
        </div>

    <% } else { %>

        <div class="text-center mb-4">
            <a href="novaPostagem" class="btn btn-primary">
                + Nova postagem
            </a>
        </div>

        <% for (Postagem postagem : postagens) { %>

            <article class="card mb-4">

                <% if (postagem.getImagem() != null
                       && !postagem.getImagem().trim().isEmpty()) { %>

                    <img
                        class="card-img-top"
                        src="<%= postagem.getImagem() %>"
                        alt="Imagem da postagem">

                <% } %>

                <div class="card-body">

                    <h2>
                        <%= postagem.getTitulo() %>
                    </h2>

                    <p>
                        <%= postagem.getConteudo() %>
                    </p>

                    <hr>

                    <p>
                        <small>
                            Publicado em
                            <%= new SimpleDateFormat("dd/MM/yyyy HH:mm")
                                    .format(postagem.getDataPublicacao()) %>
                        </small>
                    </p>

                    <div class="mt-3">

                        <a
                            href="editarPostagem?id=<%= postagem.getId() %>"
                            class="btn btn-secondary">
                            Editar
                        </a>

                        <form
                            action="excluirPostagem"
                            method="post"
                            style="display: inline;">

                            <input
                                type="hidden"
                                name="id"
                                value="<%= postagem.getId() %>">

                            <button
                                type="submit"
                                class="btn btn-danger"
                                onclick="return confirm('Tem certeza que deseja excluir esta postagem?');">
                                Excluir
                            </button>

                        </form>

                    </div>

                </div>

            </article>

        <% } %>

    <% } %>

</div>

<jsp:include page="footer.jsp"/>