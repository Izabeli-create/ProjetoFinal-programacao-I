<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp"/>

<div class="container">

    <h1>Cadastro de Usuário</h1>

    <div class="card">

        <div class="card-body">

            <h2>Criar uma conta</h2>

            <p>
                Preencha os dados abaixo para realizar seu cadastro.
            </p>

            <form action="cadastroUsuario" method="post">

                <div class="mb-3">

                    <label for="nome" class="form-label">
                        Nome
                    </label>

                    <input
                        type="text"
                        class="form-control"
                        id="nome"
                        name="nome"
                        placeholder="Digite seu nome"
                        required>

                </div>

                <div class="mb-3">

                    <label for="email" class="form-label">
                        E-mail
                    </label>

                    <input
                        type="email"
                        class="form-control"
                        id="email"
                        name="email"
                        placeholder="Digite seu e-mail"
                        required>

                </div>

                <div class="mb-4">

                    <label for="senha" class="form-label">
                        Senha
                    </label>

                    <input
                        type="password"
                        class="form-control"
                        id="senha"
                        name="senha"
                        placeholder="Digite sua senha"
                        required>

                </div>

                <div class="d-flex gap-2">

                    <button
                        type="submit"
                        class="btn btn-primary">
                        Cadastrar
                    </button>

                    <a
                        href="login"
                        class="btn btn-secondary">
                        Voltar para login
                    </a>

                </div>

            </form>

        </div>

    </div>

</div>

<jsp:include page="footer.jsp"/>