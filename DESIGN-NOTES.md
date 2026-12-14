# Notas de design — diogonasser.pt

O site publicado mantém o visual que já está em produção: cores, setas, números em serifa, botões e ordem das secções. O manual em `docs/brand/manual-normas.pdf` fica no repositório como referência, não está aplicado ao site. Nesta passagem só mudou o texto, o selo do Google no hero e três avaliações na home, no cartão que o site já usava.

Referência do manual: `docs/brand/manual-normas.pdf` (Manual de Normas Gráficas, Diogo Nasser Real Estate).

## O que os bons sites de agentes fazem

Sites de agentes da Keller Williams, da Compass e da Sotheby's, e de consultores portugueses com boa presença, repetem o mesmo percurso:

- Uma promessa clara no topo e um só pedido principal: avaliar ou contactar. O resto (simulador, zonas, vídeos) fica em segundo plano.
- A prova social fica ao lado desse pedido, não numa secção isolada no fundo. Nota do Google, uma frase curta e o link para as avaliações.
- As secções têm o mesmo ritmo: título, uma ideia, cartões iguais. O visitante não tem de reaprender o desenho em cada bloco.
- No telemóvel, o botão de contacto está sempre à mão e o texto cabe numa coluna, com corpo legível (cerca de 17 px e linha folgada).
- O contraste do texto cumpre leitura fácil. A cor de apoio não serve para parágrafos.
- O site continua rápido: sem bibliotecas novas, fontes alojadas, imagens que já estavam otimizadas.

## Marca (manual)

Três cores, e só os tons delas, mais branco e quase preto:

| Papel | Hex | Uso |
| --- | --- | --- |
| Verde escuro | `#1C3C36` | Fundos sérios, texto sobre bege, botão principal |
| Verde claro | `#80A078` | Apoio: traços, padrão, sublinhado. Não é cor de texto sobre bege (contraste ~2,4:1) |
| Bege | `#EFECD5` | Fundo das zonas claras e do cabeçalho |
| Branco / bege claro | `#FFFFFF` / `#EFECD5` | Texto sobre o verde escuro (contraste ~10:1 a 12:1) |

Tipografia oficial: Altivo (Light, Regular, Medium, Bold). Não há licença web que possamos usar, e o manual indica a Open Sans quando a Altivo não está disponível. O site usa Open Sans (400–700), em woff2, alojada em `assets/fonts/open-sans-latin.woff2`.

Logótipo: ficam as versões já no repositório (`footer-logo.png`, `brand-logo.jpeg`). Não se estica, não se pinta de outra cor, não leva sombra nem gradiente. Sobre fotografia, o cabeçalho fica numa base bege, não em cima da imagem.

Padrão gráfico: o manual tem um mosaico de quartos de círculo. Há uma versão SVG simples em `assets/brand-pattern.svg`, só no rodapé e com pouca opacidade. Os ícones de imóvel (área, quartos, elevador, garagem, casas de banho) estão no manual; o site não tem grelha de anúncios, por isso não foram aplicados.

Tom: transparência, rigor, aspeto limpo e intemporal.

## Como foi feito no código

O site público é HTML estático hidratado por um bundle React já compilado, sem código-fonte. Mudar só o HTML seria apagado ao carregar. Por isso:

- `assets/brand.css` entra depois da folha existente e troca a paleta, a fonte e o ritmo dos blocos. O React não mexe nisto.
- Textos e o selo «5,0 ★ · 87 avaliações no Google» foram postos no HTML e no bundle, no mesmo sítio, para a hidratação não os tirar.
- O selo fica no hero, junto do botão de avaliação, e a grelha de avaliações usa o mesmo tipo de cartão que o resto do site. Os casos reais mantêm-se a seguir.
- Não há schema `Review` nem `AggregateRating`.

O simulador, o formulário de WhatsApp e os vídeos continuam no bundle que já os fazia funcionar.

## Segunda passagem

A home segue esta ordem: hero com o selo do Google, números, método em passos, serviços (avaliação e IMT), três avaliações grandes com nome e estrelas, casos, vídeos, zonas, perguntas e o pedido de avaliação. Em `/testemunhos` o bloco de números saiu; a página abre nas avaliações, em grelha. Os títulos não partem palavras (`hyphens: manual` e hífen inseparável em «vê-se»). Texto normal fica em verde escuro sobre bege ou branco, ou em bege sobre verde escuro, sempre acima de 4,5:1. O verde claro não é cor de texto. O ficheiro do logótipo Keller Williams não foi alterado.
