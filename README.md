# TV compacta pixel art - Roblox

Projeto Luau para Roblox Studio: cria uma TV quadrada de 8 x 8 studs com botao
verde para iniciar/pausar o video convertido para pixel art.

## Como usar

1. Coloque `src/ReplicatedStorage/TVConfig.lua` como **ModuleScript** em
   `ReplicatedStorage`.
2. Coloque `src/ServerScriptService/Compact4KTV.server.lua` como **Script** em
   `ServerScriptService`.
3. Baixe o [video convertido para pixel art](https://github.com/user-attachments/assets/a47bcff4-3d0b-4028-8716-b9c84f2bef95)
   e envie-o no Creator Dashboard como um asset de Video.
4. Copie o Asset ID aprovado e substitua `rbxassetid://0` em
   `src/ReplicatedStorage/TVConfig.lua`.
5. Execute o jogo. A TV aparece; clique no botao verde para reproduzir ou pausar.

## O que o script cria

- Uma TV fisica compacta com painel de 8 x 8 studs.
- Tela com canvas logico de 3840 x 3840.
- Botao verde Play/Pause pequeno.
- Suporte lateral e base embaixo da TV.
- Reproducao em loop configuravel.

O MP4 convertido tem 576 x 576 pixels, 15 fps e audio preservado. O efeito de
pixel art foi feito reduzindo cada quadro a 72 x 72 pixels e ampliando com
pixels nitidos. O canvas 3840 x 3840 do Roblox nao aumenta a resolucao real do
video. O Roblox precisa aprovar o asset antes da reproducao.

## Arquivos

- `src/ServerScriptService/Compact4KTV.server.lua`: criacao da TV e controle da reproducao.
- `src/ReplicatedStorage/TVConfig.lua`: configuracoes da tela e do video.
- `reference/VID-20261212-WA0014.mp4`: video original enviado.
- `reference/video-pixel-art.mp4`: conversao pixel art para upload no Roblox.
