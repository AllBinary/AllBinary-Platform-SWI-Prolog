% Generated Code Do Not Modify

jclass('JcInputToGameKeyMapping', 'JcInputMapping', [], [f_gameKeyFactory = null, f_mappedGameKeys = null, f_platformToGameKeyMapping = null, f_negativePlatformToGameKeyMapping = null], ['instance' = null], 'org.allbinary.game.input.mapping', class).

jmethod('JcInputToGameKeyMapping', s, jclinit, [],
    [nop,
        do(scall('JcInputMapping', jclinit, [])),
        set(sf('JcInputToGameKeyMapping', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcInputToGameKeyMapping', s, jm_getNullInstance, [],
    [nop,
        if(eq(sf('JcInputToGameKeyMapping', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcInputToGameKeyMapping', 'instance'), new('JcInputToGameKeyMapping', []))], []),
        ret(sf('JcInputToGameKeyMapping', 'instance'))]).

    
jmethod('JcInputToGameKeyMapping', s, jnew, [],
    [ret(alloc('JcInputToGameKeyMapping', jinit_JcInputToGameKeyMapping, [], false))]).

jmethod('JcInputToGameKeyMapping', i, jinit_JcInputToGameKeyMapping, [],
    [nop,
        do(nv(this, 'JcInputMapping', jinit_JcInputMapping, [])),
        set(fld(this, f_gameKeyFactory), scall('JcGameKeyFactory', jm_getInstance, [])),
        set(fld(this, f_mappedGameKeys), arr([fld(fld(this, f_gameKeyFactory), f_UP), fld(fld(this, f_gameKeyFactory), f_DOWN), fld(fld(this, f_gameKeyFactory), f_LEFT), fld(fld(this, f_gameKeyFactory), f_RIGHT)])),
        set(fld(this, f_platformToGameKeyMapping), newarr([fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)], null)),
        set(fld(this, f_negativePlatformToGameKeyMapping), newarr([0], null)),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_clear, []))]).

    
jmethod('JcInputToGameKeyMapping', i, jm_clear, [],
    [nop,
        for([local(l_index, bin(i, sub, alen(fld(this, f_platformToGameKeyMapping)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(idx(fld(this, f_platformToGameKeyMapping), l_index), fld(fld(this, f_gameKeyFactory), f_NONE))])]).

    
jmethod('JcInputToGameKeyMapping', i, jm_removeAll, [],
    [nop,
        do(sup(this, 'JcInputMapping', jm_removeAll, [])),
        do(send(this, jm_clear, []))]).

    
jmethod('JcInputToGameKeyMapping', i, jm_addMapping, [l_inputToGameKeyMapping],
    [nop,
        if(any([and(ne(l_inputToGameKeyMapping, null), not(inst(l_inputToGameKeyMapping, 'JcInputToGameKeyMapping')))]), [ret(sup(this, 'JcInputMapping', jm_addMapping, [l_inputToGameKeyMapping]))], []),
        for([local(l_index, bin(i, sub, send(l_inputToGameKeyMapping, jm_getMaxMappable, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_input, send(l_inputToGameKeyMapping, jm_getInstance, [l_index])),
            if(ne(l_input, fld(fld(this, f_gameKeyFactory), f_NONE)), [
                do(send(this, jm_addAll, [l_input, send(l_inputToGameKeyMapping, jm_getMappedInput, [l_input])]))], [])])]).

    
jmethod('JcInputToGameKeyMapping', i, jm_addAll, [l_input, l_list],
    [nop,
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_mappedToInput, idx(fld(l_list, f_objectArray), l_index)),
            do(send(this, jm_add, [l_input, l_mappedToInput]))])]).

    
jmethod('JcInputToGameKeyMapping', i, jm_add, [l_input, l_mappedToInput],
    [nop,
        if(any([and(ne(l_input, null), not(inst(l_input, 'JcInput'))), and(ne(l_mappedToInput, null), not(inst(l_mappedToInput, 'JcInput')))]), [ret(sup(this, 'JcInputMapping', jm_add, [l_input, l_mappedToInput]))], []),
        do(sup(this, 'JcInputMapping', jm_add, [l_input, l_mappedToInput])),
        do(send(this, jm_set, [l_input, l_mappedToInput]))]).

    
jmethod('JcInputToGameKeyMapping', i, jm_remove, [l_input, l_mappedToInput],
    [nop,
        if(any([and(ne(l_input, null), not(inst(l_input, 'JcInput'))), and(ne(l_mappedToInput, null), not(inst(l_mappedToInput, 'JcInput')))]), [ret(sup(this, 'JcInputMapping', jm_remove, [l_input, l_mappedToInput]))], []),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_input])]), jm_append, [" == "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_mappedToInput])]), jm_toString, []), this, "InputToGameKeyMapping::remove"])),
        do(sup(this, 'JcInputMapping', jm_remove, [l_input, l_mappedToInput])),
        do(send(this, jm_set, [l_input, fld(fld(this, f_gameKeyFactory), f_NONE)]))]).

    
jmethod('JcInputToGameKeyMapping', i, jm_set, [l_input, l_mappedToInput],
    [nop,
        local(l_id, send(l_mappedToInput, jm_getId, [])),
        if(and(cmp(ge, l_id, 0), cmp(lt, l_id, alen(fld(this, f_platformToGameKeyMapping)))), [
            set(idx(fld(this, f_platformToGameKeyMapping), l_id), l_input)], [])]).

    
jmethod('JcInputToGameKeyMapping', i, jm_getMaxMappable, [],
    [nop,
        ret(alen(fld(this, f_platformToGameKeyMapping)))]).

    
jmethod('JcInputToGameKeyMapping', i, jm_getReverseInstance, [l_id],
    [nop,
        local(l_list, new('JcBasicArrayListD', [])),
        local(l_inputFactory, scall('JcInputFactory', jm_getInstance, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_platformToGameKeyMapping))), [do(pre(l_index, i, 1))], [
            if(eq(send(idx(fld(this, f_platformToGameKeyMapping), l_index), jm_getId, []), l_id), [
                local(l_input, send(l_inputFactory, jm_getInstanceById, [l_index])),
                if(ne(l_input, null), [
                    do(send(l_list, jm_add, [l_input]))], [])], [])]),
        ret(l_list)]).

    
jmethod('JcInputToGameKeyMapping', i, jm_initGameKey, [l_canvas, l_gameKey],
    [nop,
        local(l_key, send(l_canvas, jm_getKeyCode, [send(l_gameKey, jm_getId, [])])),
        if(and(cmp(lt, l_key, 0), cmp(lt, neg(i, l_key), alen(fld(this, f_negativePlatformToGameKeyMapping)))), [
            set(idx(fld(this, f_negativePlatformToGameKeyMapping), neg(i, l_key)), l_gameKey)], [
            if(cmp(gt, l_key, 0), [
            if(eq(idx(fld(this, f_platformToGameKeyMapping), l_key), fld(fld(this, f_gameKeyFactory), f_NONE)), [
                set(idx(fld(this, f_platformToGameKeyMapping), l_key), l_gameKey)], [])], [
            do(scall('JcPreLogUtil', jm_putOE, [send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_gameKey, jm_toString, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON_SEP)]), jm_appendint, [l_key]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_INIT), new('JcException', [])]))])])]).

    
jmethod('JcInputToGameKeyMapping', i, jm_getSmallestCanvasGameKeyCode, [l_canvas],
    [nop,
        local(l_nextKey, 0),
        local(l_smallestKey, 0),
        for([local(l_index, alen(fld(this, f_mappedGameKeys)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_nextKey, send(l_canvas, jm_getKeyCode, [send(idx(fld(this, f_mappedGameKeys), l_index), jm_getId, [])])),
            if(cmp(lt, l_nextKey, l_smallestKey), [
                set(l_smallestKey, l_nextKey)], [])]),
        ret(l_smallestKey)]).

    
jmethod('JcInputToGameKeyMapping', i, jm_init, [l_canvas],
    [nop,
        try([
            local(l_negativePlatformToGameKeyMapping, newarr([0], null)),
            local(l_smallestKey, send(this, jm_getSmallestCanvasGameKeyCode, [l_canvas])),
            if(cmp(lt, l_smallestKey, 0), [
                do(pre(l_smallestKey, i, -1)),
                if(cmp(lt, l_smallestKey, neg(i, 256)), [
                    set(l_smallestKey, neg(i, 256))], []),
                set(l_negativePlatformToGameKeyMapping, newarr([neg(i, l_smallestKey)], null)),
                for([local(l_index, alen(l_negativePlatformToGameKeyMapping))], cmp(ge, pre(l_index, i, -1), 0), [], [
                    set(idx(l_negativePlatformToGameKeyMapping, l_index), fld(fld(this, f_gameKeyFactory), f_NONE))]),
                set(fld(this, f_negativePlatformToGameKeyMapping), l_negativePlatformToGameKeyMapping)], []),
            for([local(l_index, alen(fld(this, f_mappedGameKeys)))], cmp(ge, pre(l_index, i, -1), 0), [], [
                do(send(this, jm_initGameKey, [l_canvas, idx(fld(this, f_mappedGameKeys), l_index)]))])], [c(['JcThrowable'], l_t, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_t]))])], none)]).

    
jmethod('JcInputToGameKeyMapping', i, jm_getInstanceForCanvas, [l_canvas, l_id],
    [nop,
        if(and(cmp(ge, l_id, 0), cmp(lt, l_id, alen(fld(this, f_platformToGameKeyMapping)))), [
            ret(idx(fld(this, f_platformToGameKeyMapping), l_id))], [
            if(and(cmp(lt, l_id, 0), cmp(lt, neg(i, l_id), alen(fld(this, f_negativePlatformToGameKeyMapping)))), [
            ret(idx(fld(this, f_negativePlatformToGameKeyMapping), neg(i, l_id)))], [
            ret(fld(fld(this, f_gameKeyFactory), f_NONE))])])]).

    
jmethod('JcInputToGameKeyMapping', i, jm_getInstance, [l_id],
    [nop,
        if(and(cmp(ge, l_id, 0), cmp(lt, l_id, alen(fld(this, f_platformToGameKeyMapping)))), [
            ret(idx(fld(this, f_platformToGameKeyMapping), l_id))], [
            if(and(cmp(lt, l_id, 0), cmp(lt, neg(i, l_id), alen(fld(this, f_negativePlatformToGameKeyMapping)))), [
            ret(idx(fld(this, f_negativePlatformToGameKeyMapping), neg(i, l_id)))], [
            ret(fld(fld(this, f_gameKeyFactory), f_NONE))])])]).

