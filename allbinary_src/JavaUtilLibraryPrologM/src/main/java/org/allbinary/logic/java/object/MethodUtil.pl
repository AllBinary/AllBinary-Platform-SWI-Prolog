% Generated Code Do Not Modify

jclass('JcMethodUtil', 'JObject', [], [], [], 'org.allbinary.logic.java.anyType', class).

jmethod('JcMethodUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcMethodUtil', s, jnew, [],
    [ret(alloc('JcMethodUtil', jinit_JcMethodUtil, [], false))]).

jmethod('JcMethodUtil', i, jinit_JcMethodUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMethodUtil', s, jm_viewAll, [l_myClass, l_lineBreak],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_method, send(l_myClass, jm_getMethods, [])),
        do(send(l_stringBuffer, jm_append, ["Methods: "])),
        do(send(l_stringBuffer, jm_append, [l_lineBreak])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_method)), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_append, [send(send(idx(l_method, l_index), jm_getReturnType, []), jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [" "])),
            do(send(l_stringBuffer, jm_append, [send(idx(l_method, l_index), jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, ["("])),
            do(scall('JcParamsUtil', jm_viewParams, [send(idx(l_method, l_index), jm_getParameterTypes, [])])),
            do(send(l_stringBuffer, jm_append, [")"])),
            do(send(l_stringBuffer, jm_append, [l_lineBreak]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

