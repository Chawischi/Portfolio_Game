# 📋 Game Design Document
# 🏔️ One Last Climb

| | |
|---|---|
| **Aluno** | Felipe da Silva Chawischi |
| **E-mail** | felipe.chawischi@catolica.edu |
| **Status** | Versão final |
| **Versão** | Jogo v1.0.1 · GDD v1.3 |
| **Última atualização** | 08/11/2026 |

---

> *"A última escalada prometida."*

**One Last Climb** é um jogo de plataforma 2D desenvolvido como projeto de portfólio acadêmico (TCC). O jogador controla **Eugene**, um velhinho teimoso e determinado que decide escalar uma montanha inteira para cumprir a última promessa que fez à sua esposa: espalhar as cinzas dela no cume.

Como o caminho oficial está bloqueado, Eugene não tem escolha — terá que ir pelo de dentro. Por uma mina escura, claustrofóbica e cheia de obstáculos.

---

## ▶️ Jogue agora

**Download (Windows e Linux):** [f3lic.itch.io/one-last-climb](https://f3lic.itch.io/one-last-climb)

---

## 🧑‍🏫 Para avaliadores

Terminar o jogo leva um tempo. Se quiser ver todas as fases e os dois finais sem jogar tudo, há uma **versão de demonstração** com atalhos de teclado, nos [Releases do GitHub](https://github.com/Chawischi/Portfolio_Game/releases) (arquivo `v1.0.1-demo`). É o mesmo jogo da v1.0.1, com apenas dois atalhos a mais. A versão oficial, sem atalhos, é a do link acima.

| Tecla | O que faz |
|---|---|
| **F1** | Pula para a próxima fase. Na Fase 5, leva ao último trecho antes da cena final |
| **F2** | Dá ao Eugene as 5 flores |

**Como ver os dois finais**
- **Final bom:** aperte **F2** (5 flores) antes de entrar na caminhada final da Fase 5.
- **Final trágico:** não aperte F2 (ou tenha menos de 5 flores) e faça a mesma caminhada.

---

## 🎮 Sobre o jogo

O jogo é **divertido primeiro**. Pular, dar dash, fazer wall jump e escalar paredes com precisão é o coração da experiência. A narrativa emocional entra pelas beiradas — nas flores que Eugene coleta pelo caminho e nos **sonhos que ele tem nos checkpoints**, onde ouve a voz de Liliana.

O jogador começa achando que está jogando uma aventura leve de um velhinho cabeçudo. Só lá na frente percebe que estava sendo partido aos poucos.

Existem **dois finais**, e o que o jogador vê depende das flores que coletou pelo caminho.

| | |
|---|---|
| **Gênero** | Plataforma 2D / Aventura / Narrativo |
| **Engine** | Godot 4.6.1 |
| **Plataformas** | PC (Windows e Linux) · download via itch.io |
| **Controles** | Teclado e Controle |
| **Status** | Versão final (v1.0.1) |

---

## 🗺️ A jornada

O jogo se divide em **5 fases**, cada uma representando um trecho da escalada:

| Fase | Ambiente | Tom |
|---|---|---|
| 1 | Base da montanha — floresta e trilha | Leve. Eugene reclama, mas segue. |
| 2 | Entrada da caverna — pedras e raízes | A leveza começa a pesar. |
| 3 | Caverna profunda | O humor diminui. As memórias ficam mais pesadas. |
| 4 | Caverna densa — o ponto mais difícil | Eugene para de falar. Só continua. |
| 5 | Caverna clareando → cume | A luz volta. Eugene chora — mas chega. |

Cada fase segue uma estrutura de três partes: **apresenta** a mecânica, **mistura** os elementos e traz o **desafio** consolidado.

---

## 🎯 Mecânicas

Todas as habilidades estão disponíveis desde o início — é o level design que ensina quando e como usá-las:

- **Pulo e pulo duplo**
- **Dash** — impulso omnidirecional (8 direções)
- **Wall jump** — saltar entre paredes
- **Escalada** — subir superfícies verticais, com resistência limitada

---

## ⌨️ Controles

| Ação | Teclado | Controle |
|---|---|---|
| Mover | Setas | Analógico esquerdo / D-Pad |
| Pular / Pulo duplo | C | Botão A (Xbox) / Cross (PlayStation) |
| Dash | X + direcional | Gatilho direito, RT (R2 no PlayStation) + direcional |
| Escalada | Z | Gatilho esquerdo, LT (L2 no PlayStation) |
| Interagir | E | Botão A |
| Pausar | Esc | Start / Options |

Todas as ações podem ser remapeadas em Opções → Controles. No controle, o botão B é reservado para voltar e cancelar nos menus.

---

## 💭 Os sonhos

Nos checkpoints, Eugene dorme. A tela escurece. A voz de Liliana fala — uma citação, um conselho, um momento do passado deles. Eugene resmuga algo ao acordar, no tom dele: entre o soturno e o involuntariamente engraçado.

> *"O destino sempre acha um jeito. Você também vai achar."*
> *— Liliana*
>
> *"O destino sou eu escalando essa montanha ridícula."*
> *— Eugene*

---

## 🎨 Direção visual

Pixel art com resolução base **320×180**, ampliada em múltiplos inteiros. A paleta muda conforme a jornada:

- 🌿 **Floresta** — verdes terrosos, tons quentes e naturais
- ⛏️ **Mina** — cinzas azulados, escuridão, iluminação pontual
- ☀️ **Cume** — verdes vivos, luz dourada, céu aberto

---

## 🏗️ Tecnologias

| Categoria | Ferramenta |
|---|---|
| Engine | Godot 4.6.1 |
| Linguagem | GDScript |
| Arte | Aseprite |
| Versionamento | Git + GitHub |
| Distribuição | Build para Windows e Linux → itch.io |

---

## 📁 Estrutura do repositório

```
📦 Portfolio_Game
├── 📂 Docs/         → GDD, mockups, wireframes e diagramas
├── 📂 Scenes/       → cenas do Godot
├── 📂 Scripts/      → scripts GDScript
├── 📂 Sprites/      → assets visuais (pixel art)
├── 📂 Audio/        → músicas e efeitos sonoros
├── 📂 Fonts/        → fonte pixel art customizada
└── 📄 project.godot → arquivo de projeto do Godot
```

---

## 📋 Documentação

O Game Design Document completo está disponível em [`Docs/`](./Docs/).

A documentação detalhada do projeto (design, mecânicas, arquitetura, decisões, playtest e setup) está na [Wiki](https://github.com/Chawischi/Portfolio_Game/wiki).

---

## 👤 Autor

**Felipe da Silva Chawischi**
felipe.chawischi@catolica.edu

---

## 📄 Licença

Código sob licença **MIT**.
Sprites e tileset criados pelo autor.
Áudio de terceiros sob **CC0** ou **CC-BY** — autores creditados na tela de créditos do jogo e na página de [Créditos e Licenças](https://github.com/Chawischi/Portfolio_Game/wiki/Cr%C3%A9ditos-e-Licen%C3%A7as) da Wiki.
