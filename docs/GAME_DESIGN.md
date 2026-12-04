# Documento de Design — Stick Man: Clube de Luta

## 1. Conceito

**Stick Man: Clube de Luta** é um jogo multiplayer de combate em arenas no Roblox. Os jogadores controlam personagens de aparência simples (Stick Man), coletam armas pelo cenário e tentam sobreviver enquanto empurram os adversários para fora da arena.

A proposta é oferecer partidas rápidas, fáceis de entender e com momentos imprevisíveis causados pelas armas, plataformas e knockback.

## 2. Pilares de experiência

1. **Fácil de começar:** controles e objetivo simples.
2. **Combate divertido:** armas com características diferentes.
3. **Arena dinâmica:** plataformas elevadas e risco de queda.
4. **Competição justa:** dano, alcance e recarga validados no servidor.
5. **Partidas rápidas:** foco em sobreviver e ser o último jogador ativo.

## 3. Loop principal

1. Jogadores aparecem na arena.
2. Procuram armas espalhadas pelo mapa.
3. Atacam e empurram os adversários.
4. Jogadores que caem na zona de eliminação são eliminados.
5. O último sobrevivente vence.
6. (Planejado) A partida termina, entrega recompensas e inicia uma nova rodada.

## 4. Arena do protótipo

A arena inicial é criada pelo servidor e contém:

- Uma plataforma principal de 120 × 4 × 120 studs.
- Três plataformas flutuantes em alturas diferentes.
- Quatro pontos de nascimento.
- Seis pontos possíveis de geração de armas.
- Uma zona de eliminação abaixo do cenário.

As posições e dimensões iniciais estão definidas em `ArenaManager`. A configuração de altura de eliminação fica em `WeaponConfig.KillY`.

## 5. Armas

As estatísticas ficam centralizadas em `ReplicatedStorage/Modules/WeaponConfig`.

| Arma | Dano | Alcance | Recarga | Knockback |
|---|---:|---:|---:|---:|
| Espada (Sword) | 20 | 7 | 0,45 s | 55 |
| Taco (Bat) | 28 | 6 | 0,85 s | 85 |
| Martelo (Hammer) | 35 | 5 | 1,10 s | 110 |

Os valores são parâmetros iniciais de balanceamento e devem ser ajustados com testes reais.

### Regras de equipamento

- O jogador pode carregar uma arma equipada por vez.
- Ao coletar outra arma, a arma equipada anteriormente é solta.
- O jogador pode soltar a arma equipada com **G**.
- Armas no chão contam para o limite de armas no mapa.
- A geração periódica respeita o limite configurado.

## 6. Combate

O cliente informa a intenção de atacar por meio de um RemoteEvent. O servidor verifica:

- Se o personagem existe e está vivo.
- Se existe uma arma equipada e reconhecida.
- Se o tempo de recarga daquela arma já passou.
- Se o alvo está dentro do alcance horizontal.
- Se o alvo está à frente do atacante.
- Se existe uma linha de visão livre entre atacante e alvo.

O servidor aplica o dano e o impulso. O cliente não escolhe o alvo, não informa o dano e não envia a força do empurrão.

## 7. Eliminação

A zona abaixo do mapa elimina personagens que a tocam, zerando a vida do Humanoid. O sistema de rodadas ainda precisa reconhecer as eliminações e determinar o vencedor.

## 8. Controles atuais

| Ação | Entrada |
|---|---|
| Atacar | Clique / ativação da Tool |
| Pular | Espaço |
| Soltar arma | G |

A ativação padrão da Tool oferece suporte básico ao toque em dispositivos móveis. Um botão de descarte próprio e suporte refinado a controle de console ainda estão planejados.

## 9. Arquitetura técnica

- **WeaponConfig:** dados e balanceamento das armas.
- **ArenaManager:** criação do mapa, spawns e zona de eliminação.
- **WeaponManager:** criação, geração, coleta e descarte de armas.
- **MainServer:** criação dos RemoteEvents, ciclo de geração e validação do combate.
- **Controls:** captura de entradas do jogador e solicitação de ataque/descarte.

## 10. Escopo futuro

- Sistema de rodadas e contagem regressiva.
- Placar, vitórias e estatísticas.
- Interface de usuário e feedback de dano.
- Mais arenas e eventos de cenário.
- Mais armas e habilidades especiais.
- Animações de ataque, queda e vitória.
- Moedas, loja, cosméticos e progressão.
- Controles dedicados para celular e console.

## 11. Critérios de teste do protótipo

- Dois ou mais jogadores conseguem entrar na arena.
- Armas aparecem sem ultrapassar o limite configurado.
- Uma arma coletada equipa corretamente.
- Coletar outra arma solta a anterior.
- Ataques respeitam alcance, direção e recarga.
- Ataques não atravessam paredes.
- O dano e o knockback são aplicados pelo servidor.
- Soltar arma com G deixa a ferramenta no mapa.
- Cair na zona de eliminação elimina o personagem.

