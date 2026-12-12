% Generated Code Do Not Modify

jclass('JcKeylessBasicArrayListCache', 'JcIndexedBasicArrayListCache', [], [f_logUtil = null, f_basicArrayListUtil = null], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcKeylessBasicArrayListCache', s, jclinit, [],
    [nop,
        do(scall('JcIndexedBasicArrayListCache', jclinit, []))]).

    
jmethod('JcKeylessBasicArrayListCache', s, jnew, [],
    [ret(alloc('JcKeylessBasicArrayListCache', jinit_JcKeylessBasicArrayListCache, [], false))]).

jmethod('JcKeylessBasicArrayListCache', i, jinit_JcKeylessBasicArrayListCache, [],
    [nop,
        do(nv(this, 'JcIndexedBasicArrayListCache', jinit_JcIndexedBasicArrayListCache, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, []))]).

    
jmethod('JcKeylessBasicArrayListCache', i, jm_get, [],
    [nop,
        try([
            if(cmp(ge, fld(this, f_index), send(fld(this, f_list), jm_size, [])), [
                do(send(this, jm_addDefault, []))], []),
            local(l_list, send(this, jm_getAt, [post(fld(this, f_index), i, 1)])),
            ret(l_list)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET), l_e])),
            ret(send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))])], none)]).

    
jmethod('JcKeylessBasicArrayListCache', i, jm_clear, [],
    [nop,
        do(sup(this, 'JcIndexedBasicArrayListCache', jm_clear, [])),
        local(l_basicArrayList, null),
        for([local(l_index, bin(i, sub, send(fld(this, f_list), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_basicArrayList, idx(fld(fld(this, f_list), f_objectArray), l_index)),
            do(send(l_basicArrayList, jm_clear, []))])]).

    
jmethod('JcKeylessBasicArrayListCache', i, jm_log, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["S: "])),
        do(send(l_stringBuffer, jm_appendint, [send(fld(this, f_list), jm_size, [])])),
        local(l_S_LABEL, " s: "),
        local(l_basicArrayList, null),
        for([local(l_index, bin(i, sub, send(fld(this, f_list), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(l_stringBuffer, jm_append, [l_S_LABEL])),
            set(l_basicArrayList, idx(fld(fld(this, f_list), f_objectArray), l_index)),
            do(send(l_stringBuffer, jm_appendint, [send(l_basicArrayList, jm_size, [])]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

