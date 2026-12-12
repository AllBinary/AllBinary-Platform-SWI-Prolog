% Generated Code Do Not Modify

jclass('JcGameKeyMappingFactory', 'JObject', [], [f_intKeyToGameKey = null], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcGameKeyMappingFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameKeyMappingFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcGameKeyMappingFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcGameKeyMappingFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcGameKeyMappingFactory', 'instance'), new('JcGameKeyMappingFactory', []))], []),
        ret(sf('JcGameKeyMappingFactory', 'instance'))]).

    
jmethod('JcGameKeyMappingFactory', s, jnew, [],
    [ret(alloc('JcGameKeyMappingFactory', jinit_JcGameKeyMappingFactory, [], false))]).

jmethod('JcGameKeyMappingFactory', i, jinit_JcGameKeyMappingFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_intKeyToGameKey), newarr([fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)], null)),
        local(l_gameKeyFactory, scall('JcGameKeyFactory', jm_getInstance, [])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_NONE)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_UP)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_DOWN)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_LEFT)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_RIGHT)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_POUND)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_STAR)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_NUM0)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_NUM1)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_NUM2)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_NUM3)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_NUM4)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_NUM5)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_NUM6)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_NUM7)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_NUM8)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_KEY_NUM9)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_GAME_A)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_GAME_B)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_GAME_C)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_GAME_D)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_FIRE)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_LEVEL_DOWN)])),
        do(send(this, jm_setGameKey, [fld(l_gameKeyFactory, f_LEVEL_UP)]))]).

    
jmethod('JcGameKeyMappingFactory', i, jm_getGameKey, [l_key],
    [nop,
        ret(idx(fld(this, f_intKeyToGameKey), l_key))]).

    
jmethod('JcGameKeyMappingFactory', i, jm_setGameKey, [l_gameKey],
    [nop,
        set(idx(fld(this, f_intKeyToGameKey), send(l_gameKey, jm_getId, [])), l_gameKey)]).

