# Stick Man: Clube de Luta

Jogo multiplayer de combate no Roblox, com personagens Stick Man, arenas com plataformas, armas espalhadas pelo mapa e partidas em que vence o último sobrevivente.

> **Status:** protótipo com arena, armas, combate e sistema inicial de rodadas. Ainda precisa ser testado e ajustado no Roblox Studio.

## Funcionalidades

- Arena construída automaticamente pelo servidor.
- Lobby separado da arena.
- Sistema automático de partidas para pelo menos 2 jogadores.
- Intervalo e contagem regressiva antes de cada partida.
- Posicionamento dos participantes na arena.
- Eliminação ao morrer ou cair da arena.
- Vitória do último jogador sobrevivente.
- Retorno ao lobby e reinício automático.
- Interface estilizada com avisos de partida e contador de jogadores vivos.
- Tela animada de resultado com campeão, quantidade de participantes e sobreviventes.
- Geração, coleta, equipamento e descarte de armas.
- Combate validado no servidor, com dano e knockback.

## Instalação no Roblox Studio

Crie a seguinte estrutura no Explorer e copie os arquivos deste repositório para os objetos correspondentes:

```text
ReplicatedStorage
└── Modules
    └── WeaponConfig (ModuleScript)

ServerScriptService
├── MainServer (Script)
├── ArenaManager (ModuleScript)
├── WeaponManager (ModuleScript)
└── RoundManager (ModuleScript)

StarterPlayer
├── StarterCharacterScripts
│   └── Controls (LocalScript)
└── StarterPlayerScripts
    └── RoundUI (LocalScript)
```

Os RemoteEvents são criados automaticamente pelo servidor: `AttackRemote`, `DropRemote`, `RoundStatusRemote` e `RoundResultRemote`.

## Como testar

1. Abra o Roblox Studio e crie uma experiência Baseplate.
2. Crie as pastas e scripts conforme a estrutura acima.
3. Cole o conteúdo dos arquivos correspondentes.
4. Abra **Test** e inicie um servidor com pelo menos dois jogadores.
5. Aguarde o intervalo e a contagem regressiva.
6. Pegue armas, ataque, solte-as com **G** e tente ser o último sobrevivente.

## Controles

| Ação | Controle |
|---|---|
| Atacar | Clique / ativação da ferramenta |
| Pular | Espaço |
| Soltar arma | G |

O botão padrão de ativação da Tool permite atacar em dispositivos móveis. Um botão dedicado para descarte ainda será adicionado.

## Documentação

- [Documento de design do jogo](docs/GAME_DESIGN.md)
- [Roadmap](docs/ROADMAP.md)

## Observações

Os arquivos deste repositório são scripts-fonte e documentação. Eles não são instalados automaticamente na experiência: os objetos correspondentes precisam ser criados no Roblox Studio ou sincronizados por uma ferramenta de desenvolvimento. Faça testes com dois ou mais jogadores antes de publicar.
