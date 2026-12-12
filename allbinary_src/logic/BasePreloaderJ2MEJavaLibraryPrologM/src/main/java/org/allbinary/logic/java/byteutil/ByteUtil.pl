% Generated Code Do Not Modify

jclass('JcByteUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.java.byteutil', class).

jmethod('JcByteUtil', s, jclinit, [],
    [nop,
        set(sf('JcByteUtil', 'instance'), new('JcByteUtil', []))]).

    
jmethod('JcByteUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcByteUtil', 'instance'))]).

    
jmethod('JcByteUtil', s, jnew, [],
    [ret(alloc('JcByteUtil', jinit_JcByteUtil, [], false))]).

jmethod('JcByteUtil', i, jinit_JcByteUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcByteUtil', i, jm_xor, [l_array, l_mask],
    [nop,
        local(l_bytes, newarr([alen(l_array)], 0)),
        local(l_size, alen(l_array)),
        local(l_index, 0),
        local(l_currentByte, 0),
        while(cmp(lt, l_index, l_size), [
            set(l_currentByte, idx(l_array, l_index)),
            set(idx(l_bytes, l_index), conv(b, bin(i, xor, l_currentByte, l_mask))),
            do(pre(l_index, i, 1))]),
        ret(l_bytes)]).

    
jmethod('JcByteUtil', i, jm_not, [l_array],
    [nop,
        local(l_bytes, newarr([alen(l_array)], 0)),
        local(l_size, alen(l_array)),
        local(l_index, 0),
        while(cmp(lt, l_index, l_size), [
            set(idx(l_bytes, l_index), conv(b, bnot(idx(l_array, l_index)))),
            do(pre(l_index, i, 1))]),
        ret(l_bytes)]).

    
jmethod('JcByteUtil', i, jm_xorByte, [l_array, l_index],
    [nop,
        local(l_mask, 0),
        if(eq(l_index, 0), [
            set(l_mask, 1)], []),
        if(eq(l_index, 1), [
            set(l_mask, 2)], []),
        if(eq(l_index, 2), [
            set(l_mask, 4)], []),
        if(eq(l_index, 3), [
            set(l_mask, 8)], []),
        if(eq(l_index, 4), [
            set(l_mask, 16)], []),
        if(eq(l_index, 5), [
            set(l_mask, 32)], []),
        if(eq(l_index, 6), [
            set(l_mask, 64)], []),
        if(eq(l_index, 7), [
            set(l_mask, conv(b, neg(i, 127)))], []),
        ret(send(this, jm_xor, [l_array, l_mask]))]).

    
jmethod('JcByteUtil', i, jm_compare, [l_newByteArray, l_oldByteArray],
    [nop,
        if(ne(alen(l_newByteArray), alen(l_oldByteArray)), [
            ret(false)], []),
        local(l_size, alen(l_newByteArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(ne(idx(l_newByteArray, l_index), idx(l_oldByteArray, l_index)), [
                ret(false)], [])]),
        ret(true)]).

    
jmethod('JcByteUtil', i, jm_compareWithStats, [l_newByteArray, l_newSize, l_oldByteArray, l_stats],
    [nop,
        if(ne(l_newSize, alen(l_oldByteArray)), [
            set(idx(l_stats, 0), neg(i, 1)),
            set(idx(l_stats, 2), l_newSize),
            set(idx(l_stats, 3), alen(l_oldByteArray)),
            ret(false)], [
            set(idx(l_stats, 0), l_newSize)]),
        set(idx(l_stats, 1), 0),
        local(l_size, l_newSize),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(ne(idx(l_newByteArray, l_index), idx(l_oldByteArray, l_index)), [
                ret(false)], []),
            do(pre(idx(l_stats, 1), i, 1))]),
        ret(true)]).

