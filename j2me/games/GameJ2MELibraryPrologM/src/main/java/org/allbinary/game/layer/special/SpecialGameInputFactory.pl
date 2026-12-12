% Generated Code Do Not Modify

jclass('JcSpecialGameInputFactory', 'JObject', [], [], ['NO_SPECIAL_GAME_INPUT' = null], 'org.allbinary.game.layer.special', class).

jmethod('JcSpecialGameInputFactory', s, jclinit, [],
    [nop,
        set(sf('JcSpecialGameInputFactory', 'NO_SPECIAL_GAME_INPUT'), new('JcSpecialGameInput', []))]).

jmethod('JcSpecialGameInputFactory', s, jnew, [],
    [ret(alloc('JcSpecialGameInputFactory', jinit_JcSpecialGameInputFactory, [], false))]).

jmethod('JcSpecialGameInputFactory', i, jinit_JcSpecialGameInputFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

