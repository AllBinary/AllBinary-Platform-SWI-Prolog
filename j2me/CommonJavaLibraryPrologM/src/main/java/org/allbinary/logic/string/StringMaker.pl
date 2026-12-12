% Generated Code Do Not Modify

jclass('JcStringMaker', 'JObject', [], [f_charArray = null, f_currentLength = 0], [], 'org.allbinary.logic.string', class).

jmethod('JcStringMaker', s, jclinit, [],
    [nop]).

    
jmethod('JcStringMaker', s, jnew, [],
    [ret(alloc('JcStringMaker', jinit_JcStringMaker, [], false))]).

jmethod('JcStringMaker', i, jinit_JcStringMaker, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_charArray), newarr([20], 0))]).

    
jmethod('JcStringMaker', i, jm_append, [l_string],
    [nop,
        local(l_stringLength, send(l_string, jm_length, [])),
        do(send(this, jm_ensureCapacity, [bin(i, add, fld(this, f_currentLength), l_stringLength)])),
        do(send(l_string, jm_getChars, [0, l_stringLength, fld(this, f_charArray), fld(this, f_currentLength)])),
        set(fld(this, f_currentLength), bin(i, add, fld(this, f_currentLength), l_stringLength)),
        ret(this)]).

    
jmethod('JcStringMaker', i, jm_appendchar, [l_c],
    [nop,
        do(send(this, jm_ensureCapacity, [bin(i, add, fld(this, f_currentLength), 1)])),
        set(idx(fld(this, f_charArray), post(fld(this, f_currentLength), i, 1)), l_c),
        ret(this)]).

    
jmethod('JcStringMaker', i, jm_appendCharArray, [l_charArray, l_start, l_end],
    [nop,
        do(send(this, jm_ensureCapacity, [bin(i, add, fld(this, f_currentLength), bin(i, sub, l_end, l_start))])),
        for([local(l_index, l_start)], cmp(lt, l_index, l_end), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_charArray), post(fld(this, f_currentLength), i, 1)), idx(l_charArray, l_index))]),
        ret(this)]).

    
jmethod('JcStringMaker', i, jm_appendbyte, [l_b],
    [nop,
        do(send(this, jm_append, [str(l_b)])),
        ret(this)]).

    
jmethod('JcStringMaker', i, jm_appendshort, [l_b],
    [nop,
        do(send(this, jm_append, [str(l_b)])),
        ret(this)]).

    
jmethod('JcStringMaker', i, jm_appendint, [l_i],
    [nop,
        do(send(this, jm_append, [str(l_i)])),
        ret(this)]).

    
jmethod('JcStringMaker', i, jm_appendlong, [l_l],
    [nop,
        do(send(this, jm_append, [str(l_l)])),
        ret(this)]).

    
jmethod('JcStringMaker', i, jm_appendfloat, [l_f],
    [nop,
        do(send(this, jm_append, [fstr(l_f)])),
        ret(this)]).

    
jmethod('JcStringMaker', i, jm_appendboolean, [l_bool],
    [nop,
        if(l_bool, [
            do(send(this, jm_ensureCapacity, [bin(i, add, fld(this, f_currentLength), 4)])),
            set(idx(fld(this, f_charArray), post(fld(this, f_currentLength), i, 1)), 116),
            set(idx(fld(this, f_charArray), post(fld(this, f_currentLength), i, 1)), 114),
            set(idx(fld(this, f_charArray), post(fld(this, f_currentLength), i, 1)), 117),
            set(idx(fld(this, f_charArray), post(fld(this, f_currentLength), i, 1)), 101)], [
            do(send(this, jm_ensureCapacity, [bin(i, add, fld(this, f_currentLength), 5)])),
            set(idx(fld(this, f_charArray), post(fld(this, f_currentLength), i, 1)), 102),
            set(idx(fld(this, f_charArray), post(fld(this, f_currentLength), i, 1)), 97),
            set(idx(fld(this, f_charArray), post(fld(this, f_currentLength), i, 1)), 108),
            set(idx(fld(this, f_charArray), post(fld(this, f_currentLength), i, 1)), 115),
            set(idx(fld(this, f_charArray), post(fld(this, f_currentLength), i, 1)), 101)]),
        ret(this)]).

    
jmethod('JcStringMaker', i, jm_ensureCapacity, [l_minSize],
    [nop,
        local(l_oldCapacity, alen(fld(this, f_charArray))),
        if(cmp(gt, l_minSize, l_oldCapacity), [
            local(l_newCapacity, bin(i, mul, l_oldCapacity, 3)),
            if(cmp(lt, l_newCapacity, l_minSize), [
                set(l_newCapacity, l_minSize)], []),
            local(l_copy, newarr([l_newCapacity], 0)),
            local(l_min, send(this, jm_min, [alen(fld(this, f_charArray)), l_newCapacity])),
            do(rt(arraycopy, [fld(this, f_charArray), 0, l_copy, 0, l_min])),
            set(fld(this, f_charArray), l_copy)], [])]).

    
jmethod('JcStringMaker', i, jm_min, [l_value, l_value2],
    [nop,
        ret(cond(cmp(le, l_value, l_value2), l_value, l_value2))]).

    
jmethod('JcStringMaker', i, jm_delete, [l_start, l_end],
    [nop,
        set(fld(this, f_currentLength), bin(i, sub, fld(this, f_currentLength), bin(i, sub, l_end, l_start))),
        ret(this)]).

    
jmethod('JcStringMaker', i, jm_length, [],
    [nop,
        ret(fld(this, f_currentLength))]).

    
jmethod('JcStringMaker', i, jm_toString, [],
    [nop,
        ret(rt(newString, [fld(this, f_charArray), 0, fld(this, f_currentLength)]))]).

