% Generated Code Do Not Modify

jclass('JcPlayerQueue', 'JObject', [], [f_commonStrings = null, f_list = null, f_max = 0], ['TOTAL' = null], 'org.allbinary.media.audio', class).

jmethod('JcPlayerQueue', s, jclinit, [],
    [nop,
        set(sf('JcPlayerQueue', 'TOTAL'), "Sounds In Queue: ")]).

    
jmethod('JcPlayerQueue', s, jnew, [l_max],
    [ret(alloc('JcPlayerQueue', jinit_JcPlayerQueue, [l_max], false))]).

jmethod('JcPlayerQueue', i, jinit_JcPlayerQueue, [l_max],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_max), l_max)]).

    
jmethod('JcPlayerQueue', i, jm_add, [l_sound],
    [nop,
        try([
            if(not(send(fld(this, f_list), jm_contains, [l_sound])), [
                do(send(fld(this, f_list), jm_add, [l_sound]))], [])], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_ADD)]))])], none)]).

    
jmethod('JcPlayerQueue', i, jm_process, [],
    [nop,
        local(l_sound, scall('JcNoSound', jm_getInstance, [])),
        try([
            local(l_played, false),
            if(cmp(gt, send(fld(this, f_list), jm_size, []), 0), [
                set(l_sound, send(fld(this, f_list), jm_removeAt, [0])),
                if(ne(l_sound, null), [
                    do(send(send(l_sound, jm_getPlayerP, []), jm_start, []))], []),
                while(cmp(gt, send(fld(this, f_list), jm_size, []), fld(this, f_max)), [
                    do(send(fld(this, f_list), jm_removeAt, [0]))]),
                set(l_played, true)], []),
            ret(l_played)], [c(['JcException'], l_e, [
            local(l_resource, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            if(ne(l_sound, null), [
                set(l_resource, send(l_sound, jm_getResource, []))], []),
            do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)]), jm_append, [l_resource]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
            ret(false)])], none)]).

    
jmethod('JcPlayerQueue', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, []))]).

    
jmethod('JcPlayerQueue', i, jm_toString, [],
    [nop,
        ret(send(send(send(new('JcStringMaker', []), jm_append, [sf('JcPlayerQueue', 'TOTAL')]), jm_appendint, [send(fld(this, f_list), jm_size, [])]), jm_toString, []))]).

