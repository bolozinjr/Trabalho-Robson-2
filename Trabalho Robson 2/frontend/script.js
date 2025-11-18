async function consultar() {
    const nome = document.getElementById("nomeAluno").value.trim();
    const div = document.getElementById("resultado");

    div.innerHTML = ""; // limpar tela

    if (!nome) {
        div.innerHTML = `<p class="error"><i class="fa-solid fa-circle-exclamation"></i> Digite um nome válido.</p>`;
        return;
    }

    const url = `https://SEU-LINK-RENDER.onrender.com/recomendar?aluno=${nome}`;

    try {
        const req = await fetch(url);
        const dados = await req.json();

        if (dados.erro) {
            div.innerHTML = `<p class="error">${dados.erro}</p>`;
            return;
        }

        let html = `<h3>Cursos recomendados para <strong>${nome}</strong>:</h3><br>`;

        dados.recomendados.forEach(curso => {
            html += `
                <div class="curso-item">
                    <i class="fa-solid fa-check-circle"></i>
                    <span>${formatarCurso(curso)}</span>
                </div>
            `;
        });

        div.innerHTML = html;

    } catch (err) {
        div.innerHTML = `<p class="error">Erro ao conectar com o servidor.</p>`;
    }
}

function formatarCurso(nome) {
    return nome.replace(/_/g, " ")
               .replace(/\b\w/g, l => l.toUpperCase());
}
