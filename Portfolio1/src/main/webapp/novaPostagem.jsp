<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp"/>

<div class="container">

    <h1>Nova Postagem</h1>

    <div class="card">

        <div class="card-body">

            <h2>Compartilhe uma ideia</h2>

            <p>
                Preencha os campos abaixo para criar uma nova publicação.
            </p>

            <form action="novaPostagem" method="post" enctype="multipart/form-data">

                <div class="mb-3">

                    <label for="titulo" class="form-label">
                        Título
                    </label>

                    <input
                        type="text"
                        class="form-control"
                        id="titulo"
                        name="titulo"
                        placeholder="Digite o título da postagem"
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
                        placeholder="Escreva o conteúdo da postagem..."
                        required></textarea>

                </div>

                <div class="mb-4">

                    <label for="imagem" class="form-label">
                        Imagem
                    </label>

                    <input
                        type="file"
                        class="form-control"
                        id="imagem"
                        name="imagem"
                        accept="image/*">

                    <small>
                        Se quiser, você pode adicionar uma imagem à publicação.
                    </small>

                </div>

                <div class="d-flex gap-2">

                    <button
                        type="submit"
                        class="btn btn-primary">
                        Publicar
                    </button>

                    <a
                        href="minhasPostagens"
                        class="btn btn-secondary">
                        Cancelar
                    </a>

                </div>

            </form>

        </div>

    </div>

</div>

<jsp:include page="footer.jsp"/>