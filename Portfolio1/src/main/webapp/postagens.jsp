<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>

<jsp:include page="header.jsp"/>

<div class="container">

    <h1>Notícias e Artigos</h1>

    <p>
        Publicações da comunidade, ideias e conteúdos reunidos em um só lugar.
    </p>

    <%
        List<Postagem> postagens =
            (List<Postagem>) request.getAttribute("postagens");
    %>

    <% if (postagens == null || postagens.isEmpty()) { %>

        <div class="alert alert-info">
            Ainda não existem publicações.
        </div>

    <% } else { %>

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

                    <h2 class="card-title">
                        <%= postagem.getTitulo() %>
                    </h2>

                    <p class="card-text">
                        <%= postagem.getConteudo() %>
                    </p>

                    <hr>

                    <p class="mb-0">

                        <small>

                            Publicado por

                            <strong>
                                <%= postagem.getAutorNome() %>
                            </strong>

                            em

                            <%= new SimpleDateFormat("dd/MM/yyyy HH:mm")
                                    .format(postagem.getDataPublicacao()) %>

                        </small>

                    </p>

                </div>

            </article>

        <% } %>

    <% } %>

</div>

<jsp:include page="footer.jsp"/>