<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp"/>

<div class="container">

    <h1>Entrar</h1>

    <% if (session.getAttribute("successMessage") != null) { %>

        <div class="alert alert-success">
            <%= session.getAttribute("successMessage") %>
        </div>

        <% session.removeAttribute("successMessage"); %>

    <% } %>

    <% if (request.getAttribute("erro") != null) { %>

        <div class="alert alert-danger">
            <%= request.getAttribute("erro") %>
        </div>

    <% } %>

    <div class="card">

        <div class="card-body">

            <h2>Bem-vindo de volta!</h2>

            <p>
                Entre na sua conta para acessar seus projetos e gerenciar
                suas publicações.
            </p>

            <form action="login" method="post">

                <div class="mb-3">

                    <label
                        class="form-label"
                        for="email">
                        E-mail
                    </label>

                    <input
                        class="form-control"
                        type="email"
                        id="email"
                        name="email"
                        placeholder="Digite seu e-mail"
                        required>

                </div>

                <div class="mb-4">

                    <label
                        class="form-label"
                        for="senha">
                        Senha
                    </label>

                    <input
                        class="form-control"
                        type="password"
                        id="senha"
                        name="senha"
                        placeholder="Digite sua senha"
                        required>

                </div>

                <div class="d-flex gap-2">

                    <button
                        class="btn btn-primary"
                        type="submit">
                        Entrar
                    </button>

                    <a
                        class="btn btn-secondary"
                        href="cadastroUsuario">
                        Criar usuário
                    </a>

                </div>

            </form>

        </div>

    </div>

</div>

<jsp:include page="footer.jsp"/>