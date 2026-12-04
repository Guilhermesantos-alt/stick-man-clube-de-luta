# Stick Man: Clube de Luta

Jogo multiplayer de combate no Roblox, com personagens Stick Man, arenas com plataformas, armas espalhadas pelo mapa e partidas em que vence o último sobrevivente.

> **Status:** protótipo inicial — arena, armas e combate básico. Sistemas de rodadas, interface, progressão e conteúdo adicional ainda estão no planejamento.

## Visão geral

- **Plataforma:** Roblox
- **Linguagem:** Luau (Roblox Lua)
- **Gênero:** luta / party game / sobrevivência em arena
- **Câmera e movimentação:** personagem Roblox em arena 3D
- **Objetivo inicial:** derrubar os adversários da arena usando armas e empurrões.

## Funcionalidades do protótipo

- Arena construída automaticamente pelo servidor.
- Plataformas elevadas e pontos de spawn.
- Geração periódica de armas.
- Armas iniciais: espada, taco e martelo.
- Coleta, equipamento e descarte de armas.
- Ataques com dano, alcance, recarga e knockback.
- Zona de eliminação abaixo da arena.
- Validação de combate no servidor.

## Instalação no Roblox Studio

Crie a seguinte estrutura no Explorer e copie os arquivos deste repositório para os objetos correspondentes:

```text
ReplicatedStorage
└── Modules
    └── WeaponConfig (ModuleScript)

ServerScriptService
├── MainServer (Script)
├── ArenaManager (ModuleScript)
└── WeaponManager (ModuleScript)

StarterPlayer
└── StarterCharacterScripts
    └── Controls (LocalScript)
```

Os RemoteEvents são criados automaticamente pelo `MainServer`.

### Como testar

1. Abra o Roblox Studio e crie uma experiência Baseplate.
2. Crie as pastas e scripts conforme a estrutura acima.
3. Cole o conteúdo dos arquivos correspondentes.
4. Abra **Test** e inicie um servidor com pelo menos dois jogadores.
5. Pegue armas, ataque, solte-as com **G** e teste a zona de eliminação.

## Controles

| Ação | Controle |
|---|---|
| Atacar | Clique / ativação da ferramenta |
| Pular | Espaço |
| Soltar arma | G |

Em dispositivos móveis, o botão padrão de ativação da Tool é usado para atacar. O descarte por botão dedicado para celular será adicionado posteriormente.

## Documentação

- [Documento de design do jogo](docs/GAME_DESIGN.md)
- [Roadmap](docs/ROADMAP.md)

## Observações

Este repositório contém scripts-fonte e documentação. Os objetos do Roblox Studio precisam ser criados na hierarquia indicada; arquivos Lua no GitHub não são instalados automaticamente na experiência. Recomenda-se testar em ambiente privado antes de publicar.

