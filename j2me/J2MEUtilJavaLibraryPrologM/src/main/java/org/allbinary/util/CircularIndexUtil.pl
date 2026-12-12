% Generated Code Do Not Modify

jclass('JcCircularIndexUtil', 'JObject', [], [f_index = 0, f_lastIndex = 0, f_size = 0], ['NULL_CIRCULAR_INDEX_UTIL' = null], 'org.allbinary.util', class).

jmethod('JcCircularIndexUtil', s, jclinit, [],
    [nop,
        set(sf('JcCircularIndexUtil', 'NULL_CIRCULAR_INDEX_UTIL'), new('JcCircularIndexUtil', [0, 0]))]).

    
jmethod('JcCircularIndexUtil', s, jnew, [l_index, l_size],
    [ret(alloc('JcCircularIndexUtil', jinit_JcCircularIndexUtil, [l_index, l_size], false))]).

jmethod('JcCircularIndexUtil', i, jinit_JcCircularIndexUtil, [l_index, l_size],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_index), 0),
        set(fld(this, f_lastIndex), 0),
        set(fld(this, f_size), 0),
        do(send(this, jm_setSize, [l_size])),
        do(send(this, jm_setIndex, [l_index]))]).

    
jmethod('JcCircularIndexUtil', i, jm_next, [],
    [nop,
        if(cmp(ge, fld(this, f_index), fld(this, f_lastIndex)), [
            set(fld(this, f_index), 0)], [
            do(pre(fld(this, f_index), i, 1))]),
        ret(fld(this, f_index))]).

    
jmethod('JcCircularIndexUtil', i, jm_previous, [],
    [nop,
        if(cmp(lt, fld(this, f_index), 1), [
            set(fld(this, f_index), fld(this, f_lastIndex))], [
            do(pre(fld(this, f_index), i, -1))]),
        ret(fld(this, f_index))]).

    
jmethod('JcCircularIndexUtil', i, jm_setIndex, [l_index],
    [nop,
        if(cmp(gt, l_index, fld(this, f_lastIndex)), [
            ret], []),
        set(fld(this, f_index), l_index)]).

    
jmethod('JcCircularIndexUtil', i, jm_getIndex, [],
    [nop,
        ret(fld(this, f_index))]).

    
jmethod('JcCircularIndexUtil', s, jm_createInstance, [l_max],
    [nop,
        ret(new('JcCircularIndexUtil', [0, l_max]))]).

    
jmethod('JcCircularIndexUtil', s, jm_createInstanceAt, [l_index, l_max],
    [nop,
        ret(new('JcCircularIndexUtil', [l_index, l_max]))]).

    
jmethod('JcCircularIndexUtil', i, jm_setSize, [l_size],
    [nop,
        set(fld(this, f_size), l_size),
        set(fld(this, f_lastIndex), bin(i, sub, l_size, 1)),
        set(fld(this, f_index), 0)]).

    
jmethod('JcCircularIndexUtil', i, jm_getSize, [],
    [nop,
        ret(fld(this, f_size))]).

    
jmethod('JcCircularIndexUtil', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_INDEX_LABEL)]), jm_appendint, [fld(this, f_index)]), jm_append, ["lastIndex: "]), jm_appendint, [fld(this, f_lastIndex)]), jm_append, ["size: "]), jm_appendint, [fld(this, f_size)]), jm_toString, []))]).

