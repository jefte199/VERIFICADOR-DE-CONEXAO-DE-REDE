# 🖥️ Verificador de Conexão IP - Multi-Unidades (PDVs / Caixas)

Script em **Batch (`.bat`)** desenvolvido para monitorar rapidamente a conectividade de rede dos caixas de supermercado (PDVs) e equipamentos em múltiplas unidades/filiais através de testes de `ping`, gerando automaticamente um relatório consolidado de falhas.

---

## 📋 Funcionalidades

* **Menu Interativo:** Permite testar uma filial específica ou rodar a verificação em todas as lojas de uma só vez.
![Print do sistema funcionando](./assets/menu.PNG)

* **Feedback Visual Imediato:** Exibe no terminal o status de cada IP (`[OK] CONECTADO` ou `[ERRO] DESCONECTADO`) e altera a cor da janela (verde para sucesso total, vermelho caso haja alguma falha).
![Print do sistema em caso erro](./assets/error.PNG)

* **Pagina de filtro:** foi adicionado uma pagina simples em html e javascript para filtrar as falhas por data ou por loja.![Print do sistema web: filtro](./assets/filter.PNG)

* **Log Automático de Erros:** Caso algum terminal esteja offline, o script cria/atualiza o arquivo `relatorio_erros.txt` com data, hora, nome da loja e o IP desconectado.
* **Suporte a UTF-8:** Configurado com `chcp 65001` para evitar problemas de acentuação no prompt do Windows.

---

## 📁 Estrutura de Pastas

Para que o script funcione corretamente, mantenha a seguinte organização de diretórios:

```text
📦 verificador-conexao-ip
 ┣ 📂 lojas
 ┃ ┣ 📄 alto.txt
 ┃ ┣ 📄 banabuiu.txt
 ┃ ┣ 📄 caixa.txt
 ┃ ┣ 📄 campo_novo.txt
 ┃ ┣ 📄 herval.txt
 ┃ ┣ 📄 matriz.txt
 ┃ ┗ 📄 quixeramobim.txt
 ┣ 📜 verificador.bat
 ┗ 📜 relatorio_erros.txt   <-- (Gerado automaticamente quando há falhas)
```

---

## ⚙️ Como Configurar

1. Crie uma pasta chamada **`lojas`** no mesmo diretório onde está o arquivo `.bat`.
2. Dentro da pasta `lojas`, crie os arquivos `.txt` correspondentes a cada unidade (`caixa.txt`, `matriz.txt`, etc.).
3. Adicione **um endereço IP por linha** dentro de cada arquivo `.txt` (sem espaços extras ou comentários).

**Exemplo (`lojas/matriz.txt`):**
```text
192.168.1.101
192.168.1.102
192.168.1.103
```

---

## 🚀 Como Usar

1. Dê um duplo clique no arquivo `.bat` (ou execute-o via CMD/PowerShell).
2. No menu principal, digite o número correspondente à loja desejada (ou **`8`** para testar todas as lojas) e pressione **Enter**.
3. Aguarde o fim dos testes:
   * Se todos os caixas responderem, a tela permanecerá **verde** com a mensagem de sucesso.
   * Se algum caixa falhar, a tela ficará **vermelha** e os detalhes serão salvos em `relatorio_erros.txt`.

**Exemplo de saída no `relatorio_erros.txt`:**
```text
==========================================
RELATORIO DE FALHAS - 30/12/2026 as 10:30
==========================================

[matriz] 192.168.1.102 - DESCONECTADO
```

---

## 🛠️ Requisitos

* Sistema Operacional **Windows** (Windows 7, 8, 10, 11 ou Windows Server).
* Permissão de rede para envio de pacotes ICMP (`ping`) até as sub-redes das filiais.

---

## 📝 Observações

* Por padrão, o script **acumula** os registros no `relatorio_erros.txt` a cada execução (histórico). Caso prefira que o relatório seja sobrescrito a cada novo teste, remova os dois pontos (`::`) da linha abaixo na seção `:iniciar_relatorio` do código:
  ```bat
  if exist "%relatorio%" del "%relatorio%"
  ```
