% Generated Code Do Not Modify

jclass('JcGameTypeFactory', 'JObject', [], [f_NULL_GAME_TYPE_ARRAY = null, f_NONE = null, f_SINGLE_PLAYER = null, f_MULTI_PLAYER = null, f_BOT = null], ['instance' = null], 'org.allbinary.game', class).

jmethod('JcGameTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameTypeFactory', 'instance'), new('JcGameTypeFactory', []))]).

jmethod('JcGameTypeFactory', s, jnew, [],
    [ret(alloc('JcGameTypeFactory', jinit_JcGameTypeFactory, [], false))]).

jmethod('JcGameTypeFactory', i, jinit_JcGameTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NULL_GAME_TYPE_ARRAY), newarr([0], null)),
        set(fld(this, f_NONE), new('JcGameType', [fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING)])),
        set(fld(this, f_SINGLE_PLAYER), new('JcGameType', ["Single Player"])),
        set(fld(this, f_MULTI_PLAYER), new('JcGameType', ["Multi Player"])),
        set(fld(this, f_BOT), new('JcGameType', ["Artificial Player"]))]).

    
jmethod('JcGameTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameTypeFactory', 'instance'))]).

