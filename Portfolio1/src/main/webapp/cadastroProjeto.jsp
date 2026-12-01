<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp"/>

<div class="container">

    <h1>Inserir Projeto</h1>

    <div class="card">

        <div class="card-body">

            <h2>Novo projeto</h2>

            <p>
                Preencha as informações abaixo para cadastrar um projeto.
            </p>

            <form action="cadastroProjeto" method="post" enctype="multipart/form-data">

                <div class="mb-3">

                    <label for="titulo" class="form-label">
                        Título do projeto
                    </label>

                    <input
                        type="text"
                        class="form-control"
                        id="titulo"
                        name="titulo"
                        placeholder="Digite o título do projeto"
                        required>

                </div>

                <div class="mb-3">

                    <label for="descricao" class="form-label">
                        Descrição
                    </label>

                    <textarea
                        class="form-control"
                        id="descricao"
                        name="descricao"
                        rows="7"
                        placeholder="Descreva o projeto..."
                        required></textarea>

                </div>

                <div class="mb-4">

                    <label for="imagem" class="form-label">
                        Imagem do projeto
                    </label>

                    <input
                        type="file"
                        class="form-control"
                        id="imagem"
                        name="imagem"
                        accept="image/*">

                </div>

                <div class="d-flex gap-2">

                    <button
                        type="submit"
                        class="btn btn-primary">
                        Cadastrar projeto
                    </button>

                    <a
                        href="listaProjeto"
                        class="btn btn-secondary">
                        Cancelar
                    </a>

                </div>

            </form>

        </div>

    </div>

</div>

<jsp:include page="footer.jsp"/>