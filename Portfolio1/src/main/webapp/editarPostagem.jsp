<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="model.Postagem" %>

<%
    Postagem postagem = (Postagem) request.getAttribute("postagem");
%>

<jsp:include page="header.jsp"/>

<div class="container">

    <h1>Editar Postagem</h1>

    <div class="card">

        <div class="card-body">

            <h2>Alterar publicação</h2>

            <% if (postagem != null) { %>

                <form action="editarPostagem" method="post" enctype="multipart/form-data">

                    <input
                        type="hidden"
                        name="id"
                        value="<%= postagem.getId() %>">

                    <div class="mb-3">

                        <label for="titulo" class="form-label">
                            Título
                        </label>

                        <input
                            type="text"
                            class="form-control"
                            id="titulo"
                            name="titulo"
                            value="<%= postagem.getTitulo() %>"
                            required>

                    </div>

                    <div class="mb-3">

                        <label for="conteudo" class="form-label">
                            Conteúdo
                        </label>

                        <textarea
                            class="form-control"
                            id="conteudo"
                            name="conteudo"
                            rows="8"
                            required><%= postagem.getConteudo() %></textarea>

                    </div>

                    <% if (postagem.getImagem() != null
                           && !postagem.getImagem().trim().isEmpty()) { %>

                        <div class="mb-3">

                            <label class="form-label">
                                Imagem atual
                            </label>

                            <img
                                src="<%= postagem.getImagem() %>"
                                alt="Imagem atual da postagem"
                                class="card-img-top mb-3">

                        </div>

                    <% } %>

                    <div class="mb-4">

                        <label for="imagem" class="form-label">
                            Alterar imagem
                        </label>

                        <input
                            type="file"
                            class="form-control"
                            id="imagem"
                            name="imagem"
                            accept="image/*">

                        <small>
                            Se não escolher uma nova imagem, a imagem atual será mantida.
                        </small>

                    </div>

                    <div class="d-flex gap-2">

                        <button
                            type="submit"
                            class="btn btn-primary">
                            Salvar alterações
                        </button>

                        <a
                            href="minhasPostagens"
                            class="btn btn-secondary">
                            Cancelar
                        </a>

                    </div>

                </form>

            <% } else { %>

                <div class="alert alert-danger">
                    Não foi possível encontrar esta postagem.
                </div>

                <a
                    href="minhasPostagens"
                    class="btn btn-secondary">
                    Voltar para minhas postagens
                </a>

            <% } %>

        </div>

    </div>

</div>

<jsp:include page="footer.jsp"/>