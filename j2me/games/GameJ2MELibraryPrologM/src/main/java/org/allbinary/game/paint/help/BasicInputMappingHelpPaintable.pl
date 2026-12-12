% Generated Code Do Not Modify

jclass('JcBasicInputMappingHelpPaintable', 'JcHelpPaintable', [], [f_gameInputMappingArray = null, f_NONE = null], [], 'org.allbinary.game.paint.help', class).

jmethod('JcBasicInputMappingHelpPaintable', s, jclinit, [],
    [nop,
        do(scall('JcHelpPaintable', jclinit, []))]).

    
jmethod('JcBasicInputMappingHelpPaintable', s, jnew, [l_gameInputMappingArray, l_basicColor],
    [ret(alloc('JcBasicInputMappingHelpPaintable', jinit_JcBasicInputMappingHelpPaintable, [l_gameInputMappingArray, l_basicColor], false))]).

jmethod('JcBasicInputMappingHelpPaintable', i, jinit_JcBasicInputMappingHelpPaintable, [l_gameInputMappingArray, l_basicColor],
    [nop,
        do(nv(this, 'JcHelpPaintable', jinit_JcHelpPaintable, ["Help Screen", fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK), l_basicColor])),
        set(fld(this, f_NONE), fld(scall('JcGameKeyFactory', jm_getInstance, []), f_NONE)),
        set(fld(this, f_gameInputMappingArray), l_gameInputMappingArray),
        do(send(this, jm_update, [fld(this, f_NONE), fld(this, f_NONE)]))]).

    
jmethod('JcBasicInputMappingHelpPaintable', i, jm_update, [l_selectedGameKey, l_selectedInput],
    [nop,
        local(l_gameKeyMapping, send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, [])),
        local(l_EQUAL, " = "),
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_size, alen(fld(this, f_gameInputMappingArray))),
        local(l_keyInfo, newarr([l_size], null)),
        local(l_gameInputMapping, null),
        local(l_gameKey, null),
        local(l_list, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_gameInputMapping, idx(fld(this, f_gameInputMappingArray), l_index)),
            set(l_gameKey, send(l_gameInputMapping, jm_getGameKey, [])),
            set(l_list, send(send(l_gameKeyMapping, jm_getInputMapping, []), jm_getMappedInput, [l_gameKey])),
            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
            set(idx(l_keyInfo, l_index), send(send(send(send(l_stringMaker, jm_append, [send(l_gameInputMapping, jm_getName, [])]), jm_append, [l_EQUAL]), jm_append, [send(this, jm_get, [l_list])]), jm_toString, []))]),
        do(sup(this, 'JcHelpPaintable', jm_setInputInfoP, [l_keyInfo]))]).

    
jmethod('JcBasicInputMappingHelpPaintable', i, jm_get, [l_keyList],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_AND, "and "),
        local(l_key, null),
        local(l_size, send(l_keyList, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_key, idx(fld(l_keyList, f_objectArray), l_index)),
            do(send(l_stringBuffer, jm_append, [send(l_key, jm_getName, [])])),
            if(cmp(lt, bin(i, add, l_index, 1), send(l_keyList, jm_size, [])), [
                if(eq(send(l_keyList, jm_size, []), 2), [
                    do(send(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [l_AND]))], [
                    if(eq(bin(i, add, l_index, 2), send(l_keyList, jm_size, [])), [
                        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA_SEP)])),
                        do(send(l_stringBuffer, jm_append, [l_AND]))], [
                        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA_SEP)]))])])], [])]),
        ret(send(l_stringBuffer, jm_toString, []))]).

