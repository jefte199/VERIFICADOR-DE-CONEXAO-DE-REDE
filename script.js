let todosRegistros = [];

const inputArquivo = document.getElementById('arquivoTxt');
const inputData = document.getElementById('filtroData');
const selectLoja = document.getElementById('filtroLoja');
const btnLimpar = document.getElementById('btnLimpar');
const tabelaCorpo = document.getElementById('tabelaCorpo');
const resumo = document.getElementById('resumo');

// 1. Lê o arquivo .txt quando selecionado
inputArquivo.addEventListener('change', (evento) => {
  const arquivo = evento.target.files[0];
  if (!arquivo) return;

  const leitor = new FileReader();
  leitor.onload = (e) => {
    processarTexto(e.target.result);
  };
  leitor.readAsText(arquivo, 'UTF-8');
});

// 2. Extrai datas, horas e lojas do texto
function processarTexto(conteudo) {
  const linhas = conteudo.split(/\r?\n/);
  todosRegistros = [];
  const lojasUnicas = new Set();

  let dataAtual = '';
  let horaAtual = '';

  for (const linha of linhas) {
    // Captura cabeçalho: RELATORIO DE FALHAS - 30/12/2026 as 9:05
    const matchData = linha.match(/RELATORIO DE FALHAS - (\d{2}\/\d{2}\/\d{4}) as\s+(\d{1,2}:\d{2})/);
    if (matchData) {
      dataAtual = matchData[1];
      horaAtual = matchData[2];
      continue;
    }

    // Captura linha da loja: [banabuiu] 192.168.7.21 - DESCONECTADO
    const matchLoja = linha.match(/^\[([^\]]+)\]\s+(.+)/);
    if (matchLoja && dataAtual) {
      const loja = matchLoja[1];
      const info = matchLoja[2];

      lojasUnicas.add(loja);
      todosRegistros.push({
        data: dataAtual,
        hora: horaAtual,
        loja: loja,
        info: info
      });
    }
  }

  preencherSelectLojas(lojasUnicas);
  aplicarFiltros();
}

// 3. Preenche o menu suspenso automaticamente com as lojas encontradas no arquivo
function preencherSelectLojas(lojas) {
  selectLoja.innerHTML = '<option value="">Todas as lojas</option>';
  Array.from(lojas).sort().forEach(loja => {
    const option = document.createElement('option');
    option.value = loja;
    option.textContent = loja;
    selectLoja.appendChild(option);
  });
}

// 4. Filtra em tempo real conforme você digita ou escolhe a loja
function aplicarFiltros() {
  const dataFiltro = inputData.value.trim();
  const lojaFiltro = selectLoja.value;

  const filtrados = todosRegistros.filter(item => {
    const bateData = !dataFiltro || item.data.includes(dataFiltro);
    const bateLoja = !lojaFiltro || item.loja === lojaFiltro;
    return bateData && bateLoja;
  });

  renderizarTabela(filtrados);
}

// 5. Desenha os resultados na tabela HTML
function renderizarTabela(lista) {
  tabelaCorpo.innerHTML = '';

  if (lista.length === 0) {
    resumo.textContent = 'Nenhum registro encontrado para os filtros aplicados.';
    return;
  }

  resumo.textContent = `Exibindo ${lista.length} registro(s).`;

  lista.forEach(item => {
    const tr = document.createElement('tr');
    tr.innerHTML = `
      <td>${item.data}</td>
      <td>${item.hora}</td>
      <td><strong>${item.loja}</strong></td>
      <td class="status-desconectado">${item.info}</td>
    `;
    tabelaCorpo.appendChild(tr);
  });
}

// Eventos para filtrar instantaneamente ao digitar/mudar
inputData.addEventListener('input', aplicarFiltros);
selectLoja.addEventListener('change', aplicarFiltros);

btnLimpar.addEventListener('click', () => {
  inputData.value = '';
  selectLoja.value = '';
  aplicarFiltros();
});
