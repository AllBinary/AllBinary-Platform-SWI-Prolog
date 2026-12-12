% Generated Code Do Not Modify

jclass('JcArrayUtil', 'JObject', [], [f_mathUtil = null], ['instance' = null], 'org.allbinary.util', class).

jmethod('JcArrayUtil', s, jclinit, [],
    [nop,
        set(sf('JcArrayUtil', 'instance'), new('JcArrayUtil', []))]).

jmethod('JcArrayUtil', s, jnew, [],
    [ret(alloc('JcArrayUtil', jinit_JcArrayUtil, [], false))]).

jmethod('JcArrayUtil', i, jinit_JcArrayUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_mathUtil), scall('JcMathUtil', jm_getInstance, []))]).

    
jmethod('JcArrayUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcArrayUtil', 'instance'))]).

    
jmethod('JcArrayUtil', i, jm_copyOf, [l_original, l_newLength],
    [nop,
        ret(send(this, jm_copyOfType, [l_original, l_newLength, send(l_original, jm_getClass, [])]))]).

    
jmethod('JcArrayUtil', i, jm_copyOfType, [l_original, l_newLength, l_newType],
    [nop,
        local(l_copy, newarr([l_newLength], null)),
        do(rt(arraycopy, [l_original, 0, l_copy, 0, send(fld(this, f_mathUtil), jm_min, [alen(l_original), l_newLength])])),
        ret(l_copy)]).

    
jmethod('JcArrayUtil', i, jm_copyOfbyte, [l_original, l_newLength],
    [nop,
        local(l_copy, newarr([l_newLength], 0)),
        do(rt(arraycopy, [l_original, 0, l_copy, 0, send(fld(this, f_mathUtil), jm_min, [alen(l_original), l_newLength])])),
        ret(l_copy)]).

    
jmethod('JcArrayUtil', i, jm_copyOfshort, [l_original, l_newLength],
    [nop,
        local(l_copy, newarr([l_newLength], 0)),
        do(rt(arraycopy, [l_original, 0, l_copy, 0, send(fld(this, f_mathUtil), jm_min, [alen(l_original), l_newLength])])),
        ret(l_copy)]).

    
jmethod('JcArrayUtil', i, jm_copyOfint, [l_original, l_newLength],
    [nop,
        local(l_copy, newarr([l_newLength], 0)),
        do(rt(arraycopy, [l_original, 0, l_copy, 0, send(fld(this, f_mathUtil), jm_min, [alen(l_original), l_newLength])])),
        ret(l_copy)]).

    
jmethod('JcArrayUtil', i, jm_copyOflong, [l_original, l_newLength],
    [nop,
        local(l_copy, newarr([l_newLength], 0)),
        do(rt(arraycopy, [l_original, 0, l_copy, 0, send(fld(this, f_mathUtil), jm_min, [alen(l_original), l_newLength])])),
        ret(l_copy)]).

    
jmethod('JcArrayUtil', i, jm_copyOfchar, [l_original, l_newLength],
    [nop,
        local(l_copy, newarr([l_newLength], 0)),
        do(rt(arraycopy, [l_original, 0, l_copy, 0, send(fld(this, f_mathUtil), jm_min, [alen(l_original), l_newLength])])),
        ret(l_copy)]).

    
jmethod('JcArrayUtil', i, jm_copyOffloat, [l_original, l_newLength],
    [nop,
        local(l_copy, newarr([l_newLength], 0.0)),
        do(rt(arraycopy, [l_original, 0, l_copy, 0, send(fld(this, f_mathUtil), jm_min, [alen(l_original), l_newLength])])),
        ret(l_copy)]).

    
jmethod('JcArrayUtil', i, jm_copyOfdouble, [l_original, l_newLength],
    [nop,
        local(l_copy, newarr([l_newLength], 0.0)),
        do(rt(arraycopy, [l_original, 0, l_copy, 0, send(fld(this, f_mathUtil), jm_min, [alen(l_original), l_newLength])])),
        ret(l_copy)]).

    
jmethod('JcArrayUtil', i, jm_copyOfboolean, [l_original, l_newLength],
    [nop,
        local(l_copy, newarr([l_newLength], false)),
        do(rt(arraycopy, [l_original, 0, l_copy, 0, send(fld(this, f_mathUtil), jm_min, [alen(l_original), l_newLength])])),
        ret(l_copy)]).

    
jmethod('JcArrayUtil', i, jm_reverse, [l_intArray],
    [nop,
        local(l_length, bin(i, sub, alen(l_intArray), 1)),
        local(l_temp, 0),
        local(l_size, bin(i, div, l_length, 2)),
        for([local(l_index, 0)], cmp(le, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_temp, idx(l_intArray, l_index)),
            set(idx(l_intArray, l_index), idx(l_intArray, bin(i, sub, l_length, l_index))),
            set(idx(l_intArray, bin(i, sub, l_length, l_index)), l_temp)])]).

    
jmethod('JcArrayUtil', i, jm_flip, [l_intArray, l_width, l_height],
    [nop,
        local(l_length, bin(i, sub, l_height, 1)),
        local(l_temp, 0),
        local(l_index, 0),
        local(l_rowIndex, 0),
        for([local(l_y, 0)], cmp(le, l_y, bin(i, div, l_length, 2)), [do(pre(l_y, i, 1))], [
            for([local(l_x, 0)], cmp(lt, l_x, l_width), [do(pre(l_x, i, 1))], [
                set(l_rowIndex, bin(i, mul, bin(i, sub, l_length, l_y), l_width)),
                set(l_index, bin(i, add, l_x, bin(i, mul, l_y, l_width))),
                set(l_temp, idx(l_intArray, l_index)),
                set(idx(l_intArray, l_index), idx(l_intArray, bin(i, add, l_rowIndex, l_x))),
                set(idx(l_intArray, bin(i, add, l_rowIndex, l_x)), l_temp)])])]).

    
jmethod('JcArrayUtil', i, jm_toStringFromTwoDimensionaArray, [l_twoDimensionalIntArray],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_endIndex, alen(l_twoDimensionalIntArray)),
        local(l_endIndex2, alen(idx(l_twoDimensionalIntArray, 0))),
        for([local(l_index, 0)], cmp(lt, l_index, l_endIndex), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_BRACE_OPEN)])),
            for([local(l_index2, 0)], cmp(lt, l_index2, l_endIndex2), [do(pre(l_index2, i, 1))], [
                do(send(l_stringBuffer, jm_appendint, [conv(i, idx(idx(l_twoDimensionalIntArray, l_index), l_index2))])),
                do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA_SEP)]))]),
            do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_BRACE_CLOSE)])),
            do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcArrayUtil', i, jm_toStringFromObjectArray, [l_objectArray],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_objectArray)), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [idx(l_objectArray, l_index)])])),
            do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA_SEP)]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcArrayUtil', i, jm_toStringFromByteArray, [l_byteArray],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_byteArray)), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_appendbyte, [idx(l_byteArray, l_index)])),
            do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA_SEP)]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

