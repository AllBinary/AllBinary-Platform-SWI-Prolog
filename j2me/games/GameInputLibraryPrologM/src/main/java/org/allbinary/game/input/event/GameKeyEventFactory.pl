% Generated Code Do Not Modify

jclass('JcGameKeyEventFactory', 'JObject', [], [f_logUtil = null, f_TOUCH_BUTTON_SOURCE_ID = 0, f_MOTION_GESTURE_SOURCE_ID = 0, f_MAX_SOURCES = 0, f_ARRAY = null], ['instance' = null], 'org.allbinary.game.input.event', class).

jmethod('JcGameKeyEventFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameKeyEventFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcGameKeyEventFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcGameKeyEventFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcGameKeyEventFactory', 'instance'), new('JcGameKeyEventFactory', []))], []),
        ret(sf('JcGameKeyEventFactory', 'instance'))]).

    
jmethod('JcGameKeyEventFactory', s, jnew, [],
    [ret(alloc('JcGameKeyEventFactory', jinit_JcGameKeyEventFactory, [], false))]).

jmethod('JcGameKeyEventFactory', i, jinit_JcGameKeyEventFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_TOUCH_BUTTON_SOURCE_ID), 2),
        set(fld(this, f_MOTION_GESTURE_SOURCE_ID), 3),
        set(fld(this, f_MAX_SOURCES), 4),
        set(fld(this, f_ARRAY), newarr([fld(this, f_MAX_SOURCES), fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)], null))]).

    
jmethod('JcGameKeyEventFactory', i, jm_init, [],
    [nop,
        local(l_nullUtil, scall('JcNullUtil', jm_getInstance, [])),
        local(l_size, fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)),
        for([local(l_index, fld(this, f_MAX_SOURCES))], cmp(ge, pre(l_index, i, -1), 0), [], [
            for([local(l_index2, l_size)], cmp(ge, pre(l_index2, i, -1), 0), [], [
                set(idx(idx(fld(this, f_ARRAY), l_index), l_index2), scall('JcGameKeyEvent', jm_createEvent, [fld(l_nullUtil, f_NULL_OBJECT), l_index, l_index2]))])])]).

    
jmethod('JcGameKeyEventFactory', i, jm_getInstanceForKey, [l_anyType, l_key],
    [nop,
        local(l_gameKeyEvent, idx(idx(fld(this, f_ARRAY), send(l_anyType, jm_getSourceId, [])), l_key)),
        ret(l_gameKeyEvent)]).

    
jmethod('JcGameKeyEventFactory', i, jm_getInstanceForInput, [l_anyType, l_input],
    [nop,
        local(l_gameKeyEvent, idx(idx(fld(this, f_ARRAY), send(l_anyType, jm_getSourceId, [])), send(l_input, jm_getId, []))),
        ret(l_gameKeyEvent)]).

