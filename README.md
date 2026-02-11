# Preço do Bitcoin 💰

O **Preço do Bitcoin** é um aplicativo simples e eficiente desenvolvido em **Flutter** que consome uma API externa para fornecer a cotação em tempo real da criptomoeda. O foco deste projeto foi o aprendizado de requisições HTTP e manipulação de dados JSON.

## 📱 Demonstração e Funcionalidades

| Funcionalidades |                               Demonstração                                |
| :--- |:-------------------------------------------------------------------------:|
| 🚀 **Consulta em Tempo Real:** Obtém o valor atualizado do Bitcoin via API.<br><br>📊 **Exibição Dinâmica:** Mostra o preço em Reais (BRL) de forma clara.<br><br>🔄 **Atualização Manual:** Botão para requisitar novos dados instantaneamente.<br><br>🌐 **Integração com API:** Uso do pacote `http` para comunicação com o Blockchain.info. | <img src="assets/preco_bitcoin_app.gif" width="250" alt="GIF do Projeto"> |

---

## 🛠️ Tecnologias e Conceitos Aplicados

Neste projeto, foram aplicadas diversas boas práticas de desenvolvimento Flutter voltadas para integração com serviços web:

* **Consumo de APIs:** Implementação de requisições assíncronas utilizando `http.get`.
* **Processamento Assíncrono:** Uso de `async` e `await` para garantir que a interface não trave durante a busca de dados.
* **Manipulação de JSON:** Decodificação de respostas de API com `json.decode`.
* **Gerenciamento de Estado:** Atualização da interface em tempo real utilizando `setState`.
* **UI/UX:** Design focado na simplicidade e usabilidade.

---

## 📂 Estrutura de Arquivos Principal

* `main.dart`: Ponto de entrada do aplicativo.
* `home.dart`: Tela principal onde ocorre a lógica de consumo da API e exibição dos preços.

---

## 🏗️ Como Rodar o Projeto

1.  **Clone o repositório:**
    ```bash
    git clone [https://github.com/TatianeMarinho/preco_bitcoin_app.git](https://github.com/TatianeMarinho/preco_bitcoin_app.git)
    ```
2.  **Instale as dependências:**
    ```bash
    flutter pub get
    ```
3.  **Execute o aplicativo:**
    ```bash
    flutter run
    ```

---
<p style="text-align: center;">Desenvolvido com ❤️ durante os estudos de Flutter</p>