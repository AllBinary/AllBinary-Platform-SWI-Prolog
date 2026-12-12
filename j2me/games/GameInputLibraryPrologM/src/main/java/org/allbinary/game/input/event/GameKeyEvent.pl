% Generated Code Do Not Modify

jclass('JcGameKeyEvent', 'JcAllBinaryEventObject', [], [f_sourceId = 0, f_repeated = false, f_key = 0, f_gameActionKey = 0, f_originalKey = 0], ['NONE' = null], 'org.allbinary.game.input.event', class).

jmethod('JcGameKeyEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, [])),
        set(sf('JcGameKeyEvent', 'NONE'), new('JcGameKeyEvent', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT), neg(i, 1), neg(i, 1), neg(i, 1), neg(i, 1), false]))]).

    
jmethod('JcGameKeyEvent', s, jm_createEvent, [l_anyType, l_sourceId, l_key],
    [nop,
        ret(new('JcGameKeyEvent', [l_anyType, l_sourceId, 0, 0, l_key, false]))]).

    
jmethod('JcGameKeyEvent', s, jnew, [l_anyType, l_sourceId, l_originalKey, l_gameActionKey, l_key, l_repeated],
    [ret(alloc('JcGameKeyEvent', jinit_JcGameKeyEvent, [l_anyType, l_sourceId, l_originalKey, l_gameActionKey, l_key, l_repeated], false))]).

jmethod('JcGameKeyEvent', i, jinit_JcGameKeyEvent, [l_anyType, l_sourceId, l_originalKey, l_gameActionKey, l_key, l_repeated],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        set(fld(this, f_sourceId), l_sourceId),
        do(send(this, jm_setOriginalKey, [l_originalKey])),
        set(fld(this, f_key), l_key),
        do(send(this, jm_setGameActionKey, [l_gameActionKey])),
        do(send(this, jm_setRepeatEvents, [l_repeated]))]).

    
jmethod('JcGameKeyEvent', i, jm_init, [l_anyType],
    [nop,
        do(send(this, jm_setSource, [l_anyType]))]).

    
jmethod('JcGameKeyEvent', i, jm_setRepeatEvents, [l_repeated],
    [nop,
        set(fld(this, f_repeated), l_repeated)]).

    
jmethod('JcGameKeyEvent', i, jm_hasRepeatEvents, [],
    [nop,
        ret(fld(this, f_repeated))]).

    
jmethod('JcGameKeyEvent', i, jm_getKey, [],
    [nop,
        ret(fld(this, f_key))]).

    
jmethod('JcGameKeyEvent', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nKey: ")])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getKey, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcGameKeyEvent', i, jm_getOriginalKey, [],
    [nop,
        ret(fld(this, f_originalKey))]).

    
jmethod('JcGameKeyEvent', i, jm_setOriginalKey, [l_originalKey],
    [nop,
        set(fld(this, f_originalKey), l_originalKey)]).

    
jmethod('JcGameKeyEvent', i, jm_getGameActionKey, [],
    [nop,
        ret(fld(this, f_gameActionKey))]).

    
jmethod('JcGameKeyEvent', i, jm_setGameActionKey, [l_gameActionKey],
    [nop,
        set(fld(this, f_gameActionKey), l_gameActionKey)]).

    
jmethod('JcGameKeyEvent', i, jm_getSourceId, [],
    [nop,
        ret(fld(this, f_sourceId))]).

