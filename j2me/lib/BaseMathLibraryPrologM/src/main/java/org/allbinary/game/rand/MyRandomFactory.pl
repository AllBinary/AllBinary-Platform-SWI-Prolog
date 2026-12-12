% Generated Code Do Not Modify

jclass('JcMyRandomFactory', 'JObject', [], [f_mathUtil = null, f_rand = null], ['instance' = null], 'org.allbinary.game.rand', class).

jmethod('JcMyRandomFactory', s, jclinit, [],
    [nop,
        set(sf('JcMyRandomFactory', 'instance'), new('JcMyRandomFactory', []))]).

    
jmethod('JcMyRandomFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMyRandomFactory', 'instance'))]).

    
jmethod('JcMyRandomFactory', s, jnew, [],
    [ret(alloc('JcMyRandomFactory', jinit_JcMyRandomFactory, [], false))]).

jmethod('JcMyRandomFactory', i, jinit_JcMyRandomFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_mathUtil), scall('JcMathUtil', jm_getInstance, [])),
        set(fld(this, f_rand), new('JcRandom', [rt(currentTimeMillis, [])]))]).

    
jmethod('JcMyRandomFactory', i, jm_setSeed, [l_seed],
    [nop,
        set(fld(this, f_rand), new('JcRandom', [l_seed]))]).

    
jmethod('JcMyRandomFactory', i, jm_getNextInt, [l_range],
    [nop,
        local(l_div, bin(i, add, bin(i, div, sf('JcInteger', 'MAX_VALUE'), l_range), 1)),
        ret(bin(i, div, send(fld(this, f_rand), jm_nextInt, []), l_div))]).

    
jmethod('JcMyRandomFactory', i, jm_getAbsoluteNextInt, [l_range],
    [nop,
        ret(send(fld(this, f_mathUtil), jm_abs, [send(this, jm_getNextInt, [l_range])]))]).

    
jmethod('JcMyRandomFactory', i, jm_getAbsoluteNextIntAllowZero, [l_range],
    [nop,
        if(eq(l_range, 0), [
            ret(0)], [
            ret(send(fld(this, f_mathUtil), jm_abs, [send(this, jm_getNextInt, [l_range])]))])]).

    
jmethod('JcMyRandomFactory', i, jm_shuffle, [l_intArray],
    [nop,
        do(send(this, jm_shuffleTotal, [l_intArray, bin(i, mul, alen(l_intArray), 7)]))]).

    
jmethod('JcMyRandomFactory', i, jm_shuffleTotal, [l_intArray, l_shuffleTotal],
    [nop,
        local(l_size, alen(l_intArray)),
        local(l_randomIndex, 0),
        local(l_randomIndex2, 0),
        local(l_value, 0),
        for([local(l_index, 0)], cmp(lt, l_index, l_shuffleTotal), [do(pre(l_index, i, 1))], [
            set(l_randomIndex, send(this, jm_getAbsoluteNextIntAllowZero, [l_size])),
            set(l_randomIndex2, send(this, jm_getAbsoluteNextIntAllowZero, [l_size])),
            set(l_value, idx(l_intArray, l_randomIndex)),
            set(idx(l_intArray, l_randomIndex), idx(l_intArray, l_randomIndex2)),
            set(idx(l_intArray, l_randomIndex2), l_value)])]).

    
jmethod('JcMyRandomFactory', i, jm_shuffle2, [l_intArray, l_intArray2],
    [nop,
        do(send(this, jm_shuffle2Total, [l_intArray, l_intArray2, bin(i, mul, alen(l_intArray), 7)]))]).

    
jmethod('JcMyRandomFactory', i, jm_shuffle2Total, [l_intArray, l_intArray2, l_shuffleTotal],
    [nop,
        local(l_size, alen(l_intArray)),
        local(l_randomIndex, 0),
        local(l_randomIndex2, 0),
        local(l_value, 0),
        local(l_value2, 0),
        for([local(l_index, 0)], cmp(lt, l_index, l_shuffleTotal), [do(pre(l_index, i, 1))], [
            set(l_randomIndex, send(this, jm_getAbsoluteNextIntAllowZero, [l_size])),
            set(l_randomIndex2, send(this, jm_getAbsoluteNextIntAllowZero, [l_size])),
            set(l_value, idx(l_intArray, l_randomIndex)),
            set(l_value2, idx(l_intArray2, l_randomIndex)),
            set(idx(l_intArray, l_randomIndex), idx(l_intArray, l_randomIndex2)),
            set(idx(l_intArray, l_randomIndex2), l_value),
            set(idx(l_intArray2, l_randomIndex), idx(l_intArray2, l_randomIndex2)),
            set(idx(l_intArray2, l_randomIndex2), l_value2)])]).

    
jmethod('JcMyRandomFactory', s, jm_main, [l_args],
    [nop,
        local(l_randomFactory, scall('JcMyRandomFactory', jm_getInstance, [])),
        local(l_stringBuilder, new('JcStringMaker', [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_size2, 100),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            do(send(send(l_stringBuilder, jm_appendint, [send(l_randomFactory, jm_getAbsoluteNextInt, [3])]), jm_append, [fld(l_commonSeps, f_COMMA)]))]),
        do(rt(println, [str(send(l_stringBuilder, jm_toString, []))])),
        do(send(l_stringBuilder, jm_delete, [0, send(l_stringBuilder, jm_length, [])])),
        local(l_intArray, newarr([52], 0)),
        local(l_intArray2, newarr([52], 0)),
        local(l_size, alen(l_intArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(l_intArray, l_index), l_index),
            set(idx(l_intArray2, l_index), l_index)]),
        do(send(l_randomFactory, jm_shuffle2, [l_intArray, l_intArray2])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(send(l_stringBuilder, jm_appendint, [idx(l_intArray, l_index)]), jm_append, [fld(l_commonSeps, f_COMMA)]))]),
        do(rt(println, [str(send(l_stringBuilder, jm_toString, []))])),
        do(send(l_stringBuilder, jm_delete, [0, send(l_stringBuilder, jm_length, [])])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(send(l_stringBuilder, jm_appendint, [idx(l_intArray2, l_index)]), jm_append, [fld(l_commonSeps, f_COMMA)]))]),
        do(rt(println, [str(send(l_stringBuilder, jm_toString, []))])),
        local(l_found, false),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_found, false),
            for([local(l_index2, 0)], cmp(lt, l_index2, l_size), [do(pre(l_index2, i, 1))], [
                if(eq(idx(l_intArray, l_index2), l_index), [
                    set(l_found, true)], [])]),
            if(not(l_found), [
                throw(new('JcRuntimeException', []))], [])])]).

