# norte_gunracks

Armários, racks e cofres de armas para servidores FiveM com **[WHIP](https://github.com/WHIPFX)** e **[whip_gunny](https://github.com/WHIPFX/whip_gunny)**. As armas guardadas ficam **à vista no prop**, com os acessórios, o carregador e a pintura com que foram guardadas.

Feito pela equipa do **Norte Roleplay** e partilhado com a comunidade.

*[English below](#english)*

| | | |
|:-:|:-:|:-:|
| ![Rack de parede (ganchos)](docs/img/nr_gunrack_wall_a.png) | ![Rack de parede (painel)](docs/img/nr_gunrack_wall_b.png) | ![Rack de chão](docs/img/nr_gunrack_floor.png) |
| `nr_gunrack_wall_a` | `nr_gunrack_wall_b` | `nr_gunrack_floor` |
| ![Armário de rede](docs/img/nr_gunlocker_mesh.png) | ![Armário de aço](docs/img/nr_gunlocker_steel.png) | ![Cofre](docs/img/nr_gunsafe.png) |
| `nr_gunlocker_mesh` | `nr_gunlocker_steel` | `nr_gunsafe` |
| ![Cofre grande](docs/img/nr_gunsafe_xl.png) | | |
| `nr_gunsafe_xl` | | |

## O que faz

- **Guardar arma:** com a arma na mão, o prompt do armário mostra "Guardar arma". Uma cópia transparente da arma mostra o lugar, as setas ← → escolhem outro, **E** guarda e **Backspace** cancela.
- **Tirar arma:** de mãos livres, "Tirar arma". A arma escolhida sobe um pouco, as setas escolhem outra e **E** tira-a para os bolsos.
- **À vista:** quem estiver perto vê as armas guardadas no armário, com acessórios, carregador e pintura.
- **Portas:** os armários abrem e fecham as portas (animadas, iguais para todos). Só se guarda e tira com as portas abertas.
- **Cofres com código:** o primeiro a abrir escolhe o código (4 a 8 algarismos). O código escreve-se **no teclado do próprio modelo**: a câmara aproxima-se e clica-se nas teclas. Fecham sozinhos 2 minutos depois da última mudança. 5 códigos errados bloqueiam o jogador 60 s. O código fica guardado no servidor, em hash.
- **Regras de lugar reais:** cada lugar foi medido com a geometria de cada arma do whip_gunny. Uma arma larga ocupa o espaço das vizinhas, e cada lugar só aceita as armas que lá cabem (armas longas, SMG, pistolas).
- **Seguro:** tudo passa pelo servidor (`SecureCallback` com parâmetros validados, distância, sessão, uma mudança de cada vez por armário). A arma muda de sítio num só `StoreMove`, com número de série, balas e acessórios.
- **O armário do GTA** (`prop_cs_gunrack`) também funciona, com 10 lugares.
- **Colocar armários** com `/gunrack` (staff): pré-visualização, rodar e subir/descer, e ficam guardados no servidor.

## Os props

| Modelo | O que é | Lugares |
|---|---|---|
| `nr_gunrack_wall_a` | Rack de parede com ganchos, armas deitadas em 2 colunas | 10 |
| `nr_gunrack_wall_b` | Rack de parede em painel, armas de pé | 6 |
| `nr_gunrack_floor` | Rack de chão, armas de pé e 4 pistolas na torre | 10 + 4 |
| `nr_gunlocker_mesh` | Armário com portas de rede, 2 SMG e 1 arma longa em cima | 10 + 3 |
| `nr_gunlocker_steel` | Armário de aço, 4 pistolas na prateleira e 4 SMG nas portas | 6 + 8 |
| `nr_gunsafe` | Cofre com código, 2 pistolas nos coldres da porta | 5 + 2 |
| `nr_gunsafe_xl` | Cofre grande com código e 2 portas | 10 + 8 |
| `prop_cs_gunrack` | O armário do GTA (pode desligar-se em `Config.UseGtaRack`) | 10 |

Os modelos e as texturas são originais, feitos de raiz em Blender com o Sollumz.

## Requisitos

- [whip_core](https://github.com/WHIPFX/whip_core) 1.0 ou mais recente
- [whip_gunny](https://github.com/WHIPFX/whip_gunny)

## Instalação

1. Põe a pasta `norte_gunracks` em `resources/` (por exemplo em `resources/[norte]/norte_gunracks`).
2. No `server.cfg`, depois do WHIP e do whip_gunny:
   ```cfg
   ensure norte_gunracks
   add_ace group.admin norte_gunracks.place allow
   ```
3. Reinicia o servidor.

> **Atenção ao restart:** reiniciar o `norte_gunracks` descarrega os modelos. Com armários à vista de jogadores, o jogo deles pode rebentar. Reinicia-o com os jogadores longe dos armários, ou com o servidor vazio.

## Pôr armários no mundo

Qualquer prop destes modelos no mundo funciona como armário, venha de onde vier:

- **`/gunrack`** (staff com `norte_gunracks.place`): abre a lista dos modelos. Também aceita o nome: `/gunrack nr_gunsafe`. O prop aparece transparente onde a câmara aponta. **Roda do rato** roda (com **Shift**, fino), **PageUp/PageDown** sobem e descem, **E** pousa e **Backspace** cancela. Os armários colocados ficam guardados no servidor e aparecem a todos.
- **`/gunrack remover`**: tira o armário colocado mais perto (até 3 m). Só tira armários **vazios**, para nenhuma arma se perder.
- **Mapas (`.ymap`) e outros recursos:** basta pôr lá o prop. O armário fica identificado pelo modelo e pela posição.

## Configuração

Tudo em [`config.lua`](config.lua): a distância para usar o armário, as portas e o fecho automático, o código dos cofres (algarismos, tentativas, bloqueio), o comando de colocar e a sua permissão, e o ponto de interação de cada modelo.

## Como funciona

- Cada armário é identificado pelo **modelo e pela posição** do prop, arredondada ao decímetro. As armas ficam num **contentor do whip_core** trancado e sem prop (`norte_gunracks:<modelo>:<posição>`), visível no gestor de contentores do `/whip`.
- Os lugares de cada arma em cada prop estão em [`data/props.lua`](data/props.lua), gerado a partir da geometria dos modelos do whip_gunny. Os do `prop_cs_gunrack` estão em [`data/prop_cs_gunrack.lua`](data/prop_cs_gunrack.lua).
- As armas desenhadas são objetos locais de cada jogo. Para mostrar os acessórios usam `CreateWeaponObject`, e são reaproveitadas em vez de apagadas (apagar estes objetos pode rebentar o GTA V Enhanced, [citizenfx/rfc #495](https://github.com/citizenfx/rfc/issues/495)).
- Dentro de interiores (MLO), as armas e as portas são postas na sala do armário, para não desaparecerem conforme o ângulo.

## Para outros recursos

Exports do cliente:

| Export | O que dá |
|---|---|
| `GetRackFit(model, weapon, slot)` | O encaixe de uma arma num lugar: `{ offset, rot, on }`, ou nil |
| `CanUseRackSlot(model, weapon, slot, occupied)` | `true` ou `false, porquê` |
| `GetRackSlotCount(model)` | Quantos lugares tem o modelo |
| `GetRackWeaponProp(weapon)` | O modelo (prop) da arma |
| `SameRoom(obj, parent)` | Põe um objeto na sala do interior de outro |
| `IgnoreEntity(entity, on)` | Este recurso deixa de tratar esse prop (para um armário com regras próprias, ex. um cacifo de polícia) |

Exports partilhados: `FitsInRack(model, { 'gunny_x', ... })`, se as armas cabem todas juntas.

Um recurso que use os mesmos modelos com regras próprias pode pôr as posições em `GlobalState.norte_gunracks_ignore = { { x, y, z }, ... }`: os props a menos de 1,5 m delas são ignorados.

## Licença

[MIT](LICENSE). Usa, muda e partilha à vontade. Um crédito ao Norte Roleplay é bem-vindo.

---

## English

Weapon racks, lockers and safes for FiveM servers running **[WHIP](https://github.com/WHIPFX)** and **[whip_gunny](https://github.com/WHIPFX/whip_gunny)**. Stored weapons are **displayed on the prop** with their attachments, magazine and tint. The in-game text is in Portuguese (Portugal); it lives in the Lua files and is easy to translate.

**Features:** store the weapon in your hand in a chosen slot (a ghost shows where, ← → to choose, E to confirm) and take it back with free hands. Lockers with animated doors, synced for everyone. Safes with a code typed **on the model's own keypad** (the camera zooms in and you click the keys), auto-close and lockout after wrong codes. Slot rules measured from each whip_gunny weapon's real geometry. Everything server-validated, one `StoreMove` per action, so serial numbers, ammo and attachments stay with the weapon. Also supports GTA's `prop_cs_gunrack`.

**Props:** 7 original models made in Blender with Sollumz (see the table above): two wall racks, a floor rack, two lockers, a safe and a large safe.

**Install:** drop the folder in `resources/`, then in `server.cfg` after WHIP and whip_gunny:

```cfg
ensure norte_gunracks
add_ace group.admin norte_gunracks.place allow
```

**Placing racks:** `/gunrack` (or `/gunrack <model>`) places one with a preview (mouse wheel rotates, Shift for fine, PageUp/PageDown height, E place, Backspace cancel). They are saved on the server. `/gunrack remover` removes the nearest placed rack if it is empty. Any prop of these models in a `.ymap` or from another resource also works.

**Restarting** the resource unloads the models: do it with players away from the racks.

**License:** MIT.
