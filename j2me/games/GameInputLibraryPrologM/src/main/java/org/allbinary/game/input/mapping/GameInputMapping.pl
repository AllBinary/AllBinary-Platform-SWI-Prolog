% Generated Code Do Not Modify

jclass('JcGameInputMapping', 'JObject', [], [f_name = null, f_gameKey = null], [], 'org.allbinary.game.input.mapping', class).

jmethod('JcGameInputMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcGameInputMapping', s, jnew, [l_name, l_gameKey],
    [ret(alloc('JcGameInputMapping', jinit_JcGameInputMapping, [l_name, l_gameKey], false))]).

jmethod('JcGameInputMapping', i, jinit_JcGameInputMapping, [l_name, l_gameKey],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_gameKey), sf('JcGameKey', 'NULL_GAME_KEY')),
        do(send(this, jm_setName, [l_name])),
        do(send(this, jm_setGameKey, [l_gameKey]))]).

    
jmethod('JcGameInputMapping', i, jm_setGameKey, [l_gameKey],
    [nop,
        set(fld(this, f_gameKey), l_gameKey)]).

    
jmethod('JcGameInputMapping', i, jm_getGameKey, [],
    [nop,
        ret(fld(this, f_gameKey))]).

    
jmethod('JcGameInputMapping', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcGameInputMapping', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

