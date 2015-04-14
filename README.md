# **Game The Ultimate Viking** #

## **História** ##

Após anos de pilhagem os vikings da ilha de Drifandi conquistaram muitos inimigos, a maioria deles piratas. Porém tinham uma vantagem, apenas os moradores desta ilha conheciam sua localização. Um dia, após pilharem um navio em alto mar, o papagaio do capitão, sem ser notado, ocultou-se no navio viking, e após chegarem na ilha, retornou ao capitão e os guiou até a ilha de Drifandi. Chegando sem serem notados, destruíram todos os guerreiros e seus suprimentos. Apenas o viking mais bravo da ilha sobreviveu, “Agnar o Guerreiro”.
Agnar era um méstre na arte do machado, e aproveitando tudo que lhe restará jurou defender com sua vida o que restou de Drifandi.

## **Definições** ##
**Estilo de jogo:** Tower Defence onde Agnar esteja na estremidade esquerda da tela e os inimigos venham da estremidade direita da tela em sua direção

**Quantidade de jogadores:** 1

**Quantidade de fases:**  “Endless Mode”

**Condição para vitória:**  Não há. Baseado em "Best Score"

**Condição para derrota:** Se 3 inimigos ultrapassar a linha do herói

**Jogabilidade:** Deve ser um jogo simples, baseado em “tap” para disparar seus machados e matar seus inimigos.

**Inimigos:** Deve possuir 2 tipos de inimigos com as seguintes características:

* Inimigo 1: Velocidade rápida porém com pouca resistência
* Inimigo 2: Velocidade moderada com uma resistência moderada

**Power UP:**  Sim, faz com que o poder de Agnar aumente temporariamente

## **Regras** ##
- O app deve ser feito para iPad na posição landscape (1024w x 768h)
- O app, deve possuir 3 cenas: Intro (Apresentação / Loading / splash personalizada), Home (Exibição do nome do jogo, botão iniciar e exibição Hi-Score) e Ingame (jogo propriamente dito)
- O jogo deve possuir sistema de pause/resume com feedback ao jogador
- Na cena do jogo, o botao "quit" deve ser uma opção ao usuário para retornar à home
- O viking deve ficar fixo no extremo esquerdo da tela com uma pequena margem
- Os inimigos devem vir, em uma linha reta, do extremo direito em direção ao extremo esquerdo
- Uma faixa indicativa de inimigos ultrapassados deve ser colocada logo atrás do viking. Ela deve ter o seguinte comportamento: Verde: Estado inicial - Amarelo: 1 inimigo ultrapassou a faixa - Vermelho: 2 inimigos ultrapassaram a faixa. Caso mais um inimigo ultrapasse, o jogo deve ser finalizado.
- Ao dar um tap na tela, o projétil deve ser arremessado da posição do viking até a posição do toque. Caso não acerte um inimigo, o machado deve seguir a projeção até que saia da tela
- Ao matar um pirata, deve haver uma chance de 10% deste deixar um powerup ao jogador. Ao dar um "tap" no powerup, Agnar deve ficar "vermelho" e seu poder deve ser aumentado em 3x durante 10 segundos. Durante o tempo de powerup, não pode haver nenhuma chance de outro powerup aparecer.
- Os inimigos deve ser adicionados aleatoreamente seguindo a seguinte chance de aparição dos tipos: Inimigo 1 = 70% - Inimigo 2 = 30%
- Como base, os status iniciais dos inimigos devem ser (HP = Pontos de vida / SP = Pontos de velocidade): Inimigo 1 = (3 HP / 6 SP) - Inimigo 2 = (7 HP / 3 SP)
- Cada inimigo deve ter uma pontuação diferente ao ser destruído: Inimigo 1 = 3 pontos - Inimigo 2 = 7 pontos
- Os sprites dos inimigos devem ser animados
- O machado de Agnar dever se movimentar girando até seu destino
- Sempre que um inimigo for destruído, "particulas splash" deve aparecer para representar sua morte
- A cada 50 pontos que o jogador fizer, a geração dos inimigos deve ser ligeiramente acelerada, fazendo assim com que a dificuldade aumente
- Toda música e som deve ser aplicado à cada situação

## **Imagens** ##
￼￼![iOS Simulator Screen Shot Mar 4, 2015, 10.05.14 AM.png](https://bitbucket.org/repo/9yq9e9/images/3955431327-iOS%20Simulator%20Screen%20Shot%20Mar%204,%202015,%2010.05.14%20AM.png)

Loading screen

￼![iOS Simulator Screen Shot Mar 4, 2015, 10.05.16 AM.png](https://bitbucket.org/repo/9yq9e9/images/1974921610-iOS%20Simulator%20Screen%20Shot%20Mar%204,%202015,%2010.05.16%20AM.png)

Home Screen

￼![iOS Simulator Screen Shot Mar 4, 2015, 10.05.19 AM.png](https://bitbucket.org/repo/9yq9e9/images/3118502155-iOS%20Simulator%20Screen%20Shot%20Mar%204,%202015,%2010.05.19%20AM.png)

Inicio do jogo

￼![iOS Simulator Screen Shot Mar 4, 2015, 10.05.41 AM.png](https://bitbucket.org/repo/9yq9e9/images/978613882-iOS%20Simulator%20Screen%20Shot%20Mar%204,%202015,%2010.05.41%20AM.png)

Geração dos inimigos

￼![iOS Simulator Screen Shot Mar 4, 2015, 10.08.22 AM.png](https://bitbucket.org/repo/9yq9e9/images/3676339097-iOS%20Simulator%20Screen%20Shot%20Mar%204,%202015,%2010.08.22%20AM.png)

Particulas na morte de inimigo

￼![iOS Simulator Screen Shot Mar 4, 2015, 10.08.09 AM.png](https://bitbucket.org/repo/9yq9e9/images/2726718217-iOS%20Simulator%20Screen%20Shot%20Mar%204,%202015,%2010.08.09%20AM.png)

Powerup gerado após morte do inimigo

￼![iOS Simulator Screen Shot Mar 4, 2015, 10.05.53 AM.png](https://bitbucket.org/repo/9yq9e9/images/1663445288-iOS%20Simulator%20Screen%20Shot%20Mar%204,%202015,%2010.05.53%20AM.png)

Agnar com powerup

￼![iOS Simulator Screen Shot Mar 4, 2015, 10.06.13 AM.png](https://bitbucket.org/repo/9yq9e9/images/3880878310-iOS%20Simulator%20Screen%20Shot%20Mar%204,%202015,%2010.06.13%20AM.png)

Status quando um inimgo ultrapassar a linha

￼![iOS Simulator Screen Shot Mar 4, 2015, 10.08.45 AM.png](https://bitbucket.org/repo/9yq9e9/images/2710216943-iOS%20Simulator%20Screen%20Shot%20Mar%204,%202015,%2010.08.45%20AM.png)

Status quando dois inimgos ultrapassarem a linha

￼![iOS Simulator Screen Shot Mar 4, 2015, 10.09.45 AM.png](https://bitbucket.org/repo/9yq9e9/images/62402830-iOS%20Simulator%20Screen%20Shot%20Mar%204,%202015,%2010.09.45%20AM.png)

Fim de jogo apos 3 inimigos ultrapassarem a linha

## **Desafios Extras** ##
* Pause/Resume ao sair do jogo: Caso o jogo esteja em andamento e o usuário sair do jogo utilizando o "home button" do dispositivo, o jogo deve entrar em modo pause da mesma forma que ao clicar no botão "pause" durante o jogo
* Customização dos elementos: Com o jogo criado, altere as imagens mudando o tema do jogo. Não esqueca de fazer alterações nos tamanhos dos elementos e outras propriedades que dependam do conteúdo e formato das imagens utilizadas
* Agnar animado: Fazer com que Agnar tenha animaçao ao arremeçar um machado
* App Universal: Construir um app único que funcione tanto para iPhone de 3.5'' e 4'' quanto para iPad. Ambos apenas em landscape