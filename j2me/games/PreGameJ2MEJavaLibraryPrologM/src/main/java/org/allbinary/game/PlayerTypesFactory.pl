% Generated Code Do Not Modify

jclass('JcPlayerTypesFactory', 'JObject', [], [f_PLAYER_TYPE_ONE = null, f_PLAYER_TYPE_TWO = null, f_PLAYER_TYPE_THREE = null], ['SINGLETON' = null], 'org.allbinary.game', class).

jmethod('JcPlayerTypesFactory', s, jclinit, [],
    [nop,
        set(sf('JcPlayerTypesFactory', 'SINGLETON'), new('JcPlayerTypesFactory', []))]).

jmethod('JcPlayerTypesFactory', s, jnew, [],
    [ret(alloc('JcPlayerTypesFactory', jinit_JcPlayerTypesFactory, [], false))]).

jmethod('JcPlayerTypesFactory', i, jinit_JcPlayerTypesFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PLAYER_TYPE_ONE), new('JcPlayerType', ["Player Type One", 0])),
        set(fld(this, f_PLAYER_TYPE_TWO), new('JcPlayerType', ["Player Type Two", 1])),
        set(fld(this, f_PLAYER_TYPE_THREE), new('JcPlayerType', ["Player Type Three", 2]))]).

    
jmethod('JcPlayerTypesFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPlayerTypesFactory', 'SINGLETON'))]).

