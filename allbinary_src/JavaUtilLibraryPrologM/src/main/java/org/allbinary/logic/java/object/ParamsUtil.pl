% Generated Code Do Not Modify

jclass('JcParamsUtil', 'JObject', [], [], [], 'org.allbinary.logic.java.anyType', class).

jmethod('JcParamsUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcParamsUtil', s, jnew, [],
    [ret(alloc('JcParamsUtil', jinit_JcParamsUtil, [], false))]).

jmethod('JcParamsUtil', i, jinit_JcParamsUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcParamsUtil', s, jm_viewParams, [l_params],
    [nop,
        if(ne(l_params, null), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_params)), [do(pre(l_index, i, 1))], [
                do(send(l_stringBuffer, jm_append, [" "])),
                do(send(l_stringBuffer, jm_append, [send(idx(l_params, l_index), jm_getName, [])]))]),
            ret(send(l_stringBuffer, jm_toString, []))], [
            ret("Params Null")])]).

