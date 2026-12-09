# Quero Cafè

Jogo 2D de atendimento e entrega de pedidos em uma cafeteria, desenvolvido na **Godot Engine** com **GDScript** como trabalho acadêmico.

## Descrição e Objetivo

Em **Quero Cafè**, o jogador controla um atendente em um ambiente 2D e precisa gerenciar pedidos de clientes distribuídos em mesas. O objetivo é atender os pedidos corretamente dentro do tempo limite, acumulando o maior número possível de entregas:

1. Aproximar-se de um cliente (NPC) e aceitar o pedido.
2. Ir até o balcão para retirar o pedido.
3. Retornar e entregar o pedido ao cliente correto antes que o cronômetro chegue a zero.

### Funcionalidades Implementadas

* **Movimentação 2D:** deslocamento horizontal, pulo e animações (`idle`, `run`, `jump`) em `character_body_2d.gd`.
* **Sistema de interação por área:** detecção de proximidade (`InteractionArea`) para interagir com clientes (`npc.gd`) e balcão (`counter.gd`).
* **Gerenciamento de pedidos e dificuldade progressiva (`ordermanager.gd`):**
  * Tempo inicial de 20 segundos por pedido.
  * Redução de 2 segundos no tempo limite a cada entrega concluída (até o mínimo de 5 segundos).
  * Penalidade de 3 segundos ao tentar entregar para o cliente errado.
  * Remoção do cliente caso o tempo se esgote.
  * Interface (HUD) exibindo mensagens de status, contador de entregas e cronômetro.
* **Áudio e Menu de Pausa:** música de fundo em loop (`main.gd`) e menu de pausa com opções de continuar ou sair (`pause_menu_(canvas_layer).gd`).

---

## Tecnologias Utilizadas

* **Engine:** [Godot Engine](https://godotengine.org/) (configurado com `config_version=5`, recursos `4.7` e renderer `Forward Plus`)
* **Linguagem:** GDScript
* **Recursos:** Cenas 2D (`.tscn`), `TileMapLayer`, sprites 2D (`.png`) e áudio (`.mp3`)

---

## Estrutura do Projeto

```text
.
├── Main.tscn                      # Cena principal do jogo (cenário, NPCs, balcão, HUD e áudio)
├── character_body_2d.tscn         # Cena do personagem jogável
├── npc.tscn                       # Cena base dos clientes (NPCs)
├── main.gd                        # Controle inicial da cena e música de fundo em loop
├── character_body_2d.gd           # Movimentação, física, animações e interação do jogador
├── ordermanager.gd                # Lógica dos pedidos, temporizador, entregas e HUD
├── counter.gd                     # Interação com o balcão para retirada de pedidos
├── npc.gd                         # Interação com os NPCs para solicitar/receber pedidos
├── pause_menu_(canvas_layer).gd   # Controle do menu de pausa (Continue / Quit)
├── project.godot                  # Configurações do projeto Godot
├── export_presets.cfg             # Preset de exportação para Windows Desktop (x86_64)
└── *.png / *.mp3 / *.svg          # Sprites, tilesets, ícone e áudio utilizados no jogo
```

---

## Pré-requisitos

* **Godot Engine** compatível com o projeto (configurado com recursos da versão `4.7` / Godot 4).
* **Git** (opcional, caso deseje clonar o repositório via linha de comando).

---

## Instalação

1. Clone este repositório ou faça o download do código-fonte em ZIP:
   ```bash
   git clone <URL_DO_REPOSITORIO>
   ```
2. Abra a **Godot Engine**.
3. Na tela inicial do Project Manager, clique em **Import** (Importar).
4. Selecione o arquivo `project.godot` na pasta do projeto e clique em **Import & Edit**.

---

## Como Executar

### Pelo editor da Godot
1. Com o projeto aberto na Godot Engine, clique no botão **Run Project** (ou pressione `F5`).
2. A cena principal (`Main.tscn`) será iniciada automaticamente.

### Gerando executável (opcional)
O arquivo `export_presets.cfg` já possui uma predefinição configurada para **Windows Desktop (`x86_64`)**:
1. No menu superior da Godot, acesse **Project > Export...**
2. Selecione **Windows Desktop** e clique em **Export Project** (certifique-se de ter os *Export Templates* instalados na Godot).

---

## Controles e Exemplo de Utilização

| Tecla / Ação | Função |
| :--- | :--- |
| `Setas ← / →` (`ui_left` / `ui_right`) | Mover o personagem para esquerda e direita |
| `Espaço` / `Enter` (`ui_accept`) | Pular |
| `E` (`interact`) | Interagir com cliente ou balcão |
| `Esc` (`ui_cancel`) | Abrir/fechar menu de pausa |

### Fluxo básico de uma entrega
1. Ande até um dos clientes posicionados nas mesas e pressione **`E`** — a interface exibirá *"Pedido aceito! Vá até o balcão."* e o cronômetro iniciará a contagem regressiva.
2. Vá até o balcão à esquerda e pressione **`E`** — a mensagem mudará para *"Pedido retirado! Entregue ao NPC!"*.
3. Retorne ao mesmo cliente que fez o pedido e pressione **`E`** antes que o tempo acabe para contabilizar a entrega em `ENTREGAS`.

---

## Informações Acadêmicas

* **Instituição:** [Nome da Instituição]
* **Disciplina:** [Nome da Disciplina]
* **Professor(a):** [Nome do(a) Professor(a)]
* **Aluno(a):** [Nome do(a) Aluno(a)]
