% Generated Code Do Not Modify

jclass('JcGeologicalResource', 'JObject', [], [f_total = 0, f_initTotal = 0], [], 'org.allbinary.game.layer.geological.resources', class).

jmethod('JcGeologicalResource', s, jclinit, [],
    [nop]).

    
jmethod('JcGeologicalResource', s, jnew, [l_initTotal],
    [ret(alloc('JcGeologicalResource', jinit_JcGeologicalResource, [l_initTotal], false))]).

jmethod('JcGeologicalResource', i, jinit_JcGeologicalResource, [l_initTotal],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_initTotal), l_initTotal),
        do(send(this, jm_init, []))]).

    
jmethod('JcGeologicalResource', i, jm_init, [],
    [nop,
        do(send(this, jm_setTotal, [fld(this, f_initTotal)]))]).

    
jmethod('JcGeologicalResource', i, jm_add, [l_value],
    [nop,
        local(l_max, sf('JcInteger', 'MAX_VALUE')),
        if(cmp(gt, bin(i, add, send(this, jm_getTotal, []), l_value), l_max), [
            do(send(this, jm_setTotal, [l_max]))], [
            do(send(this, jm_setTotal, [bin(i, add, send(this, jm_getTotal, []), l_value)]))])]).

    
jmethod('JcGeologicalResource', i, jm_remove, [l_value],
    [nop,
        if(cmp(lt, bin(i, sub, send(this, jm_getTotal, []), l_value), 0), [
            do(send(this, jm_setTotal, [0]))], [
            do(send(this, jm_setTotal, [bin(i, sub, send(this, jm_getTotal, []), l_value)]))])]).

    
jmethod('JcGeologicalResource', i, jm_getTotal, [],
    [nop,
        ret(fld(this, f_total))]).

    
jmethod('JcGeologicalResource', i, jm_setTotal, [l_total],
    [nop,
        set(fld(this, f_total), l_total)]).

