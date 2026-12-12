% Generated Code Do Not Modify

jclass('JcGameKey', 'JcInput', [], [], ['NULL_GAME_KEY' = null], 'org.allbinary.game.input', class).

jmethod('JcGameKey', s, jclinit, [],
    [nop,
        do(scall('JcInput', jclinit, [])),
        set(sf('JcGameKey', 'NULL_GAME_KEY'), new('JcGameKey', [neg(i, 1), fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING)]))]).

    
jmethod('JcGameKey', s, jnew, [l_key, l_name],
    [ret(alloc('JcGameKey', jinit_JcGameKey, [l_key, l_name], false))]).

jmethod('JcGameKey', i, jinit_JcGameKey, [l_key, l_name],
    [nop,
        do(nv(this, 'JcInput', jinit_JcInput, [l_key, l_name]))]).

    
jmethod('JcGameKey', i, jm_toString, [],
    [nop,
        ret(send(send(send(new('JcStringMaker', []), jm_append, ["GameKey "]), jm_append, [sup(this, 'JcInput', jm_toString, [])]), jm_toString, []))]).

