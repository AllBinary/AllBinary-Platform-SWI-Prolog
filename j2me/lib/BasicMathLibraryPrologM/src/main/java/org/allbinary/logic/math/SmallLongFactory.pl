% Generated Code Do Not Modify

jclass('JcSmallLongFactory', 'JObject', [], [f_NEGATIVE_MAX = 0, f_POSITIVE_MAX = 0, f_INTEGER_ARRAY = null, f_STRING_ARRAY = null, f_MIN = 0, f_lastMin = 0, f_lastNegativeMin = 0], ['instance' = null], 'org.allbinary.logic.math', class).

jmethod('JcSmallLongFactory', s, jclinit, [],
    [nop,
        set(sf('JcSmallLongFactory', 'instance'), new('JcSmallLongFactory', []))]).

    
jmethod('JcSmallLongFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSmallLongFactory', 'instance'))]).

    
jmethod('JcSmallLongFactory', i, jm_initWithRange, [l_value, l_negativeValue],
    [nop,
        for([local(l_index, bin(i, sub, l_value, 1))], cmp(ge, l_index, fld(this, f_lastMin)), [do(pre(l_index, i, -1))], [
            set(idx(fld(this, f_INTEGER_ARRAY), bin(i, add, l_index, fld(this, f_NEGATIVE_MAX))), l_index)]),
        for([local(l_index, bin(i, sub, l_negativeValue, 1))], cmp(ge, l_index, fld(this, f_lastNegativeMin)), [do(pre(l_index, i, -1))], [
            set(idx(fld(this, f_INTEGER_ARRAY), l_index), neg(i, l_index))]),
        if(cmp(lt, fld(this, f_lastMin), l_value), [
            set(fld(this, f_lastMin), l_value),
            set(fld(this, f_MIN), l_value)], []),
        if(cmp(lt, fld(this, f_lastNegativeMin), l_negativeValue), [
            set(fld(this, f_lastNegativeMin), l_negativeValue)], [])]).

    
jmethod('JcSmallLongFactory', i, jm_init, [],
    [nop,
        if(eq(idx(fld(this, f_INTEGER_ARRAY), 0), null), [
            if(or(cmp(lt, fld(this, f_lastMin), fld(this, f_POSITIVE_MAX)), cmp(lt, fld(this, f_lastNegativeMin), fld(this, f_NEGATIVE_MAX))), [
                for([local(l_index, bin(i, sub, fld(this, f_POSITIVE_MAX), 1))], cmp(ge, l_index, fld(this, f_lastMin)), [do(pre(l_index, i, -1))], [
                    set(idx(fld(this, f_INTEGER_ARRAY), bin(i, add, l_index, fld(this, f_NEGATIVE_MAX))), l_index)]),
                for([local(l_index, bin(i, sub, fld(this, f_NEGATIVE_MAX), 1))], cmp(ge, l_index, fld(this, f_lastNegativeMin)), [do(pre(l_index, i, -1))], [
                    set(idx(fld(this, f_INTEGER_ARRAY), l_index), neg(i, l_index))]),
                set(fld(this, f_lastMin), fld(this, f_POSITIVE_MAX)),
                set(fld(this, f_lastNegativeMin), fld(this, f_NEGATIVE_MAX))], [])], [])]).

    
jmethod('JcSmallLongFactory', s, jnew, [],
    [ret(alloc('JcSmallLongFactory', jinit_JcSmallLongFactory, [], false))]).

jmethod('JcSmallLongFactory', i, jinit_JcSmallLongFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NEGATIVE_MAX), 500),
        set(fld(this, f_POSITIVE_MAX), 0x2D1),
        set(fld(this, f_INTEGER_ARRAY), newarr([bin(i, add, fld(this, f_NEGATIVE_MAX), fld(this, f_POSITIVE_MAX))], null)),
        set(fld(this, f_STRING_ARRAY), newarr([bin(i, add, fld(this, f_NEGATIVE_MAX), fld(this, f_POSITIVE_MAX))], null)),
        set(fld(this, f_MIN), 0),
        set(fld(this, f_lastMin), 0),
        set(fld(this, f_lastNegativeMin), 0)]).

    
jmethod('JcSmallLongFactory', i, jm_getInstanceNoThrow, [l_index],
    [nop,
        if(cmp(gt, bin(l, add, l_index, conv(l, fld(this, f_NEGATIVE_MAX))), conv(l, bin(i, sub, alen(fld(this, f_INTEGER_ARRAY)), 1))), [
            ret(idx(fld(this, f_INTEGER_ARRAY), bin(i, add, neg(i, 1), fld(this, f_NEGATIVE_MAX))))], []),
        ret(idx(fld(this, f_INTEGER_ARRAY), bin(i, add, conv(i, l_index), fld(this, f_NEGATIVE_MAX))))]).

    
jmethod('JcSmallLongFactory', i, jm_getString, [l_index],
    [nop,
        local(l_i, bin(i, add, l_index, fld(this, f_NEGATIVE_MAX))),
        if(eq(idx(fld(this, f_STRING_ARRAY), l_i), null), [
            set(idx(fld(this, f_STRING_ARRAY), l_i), send(idx(fld(this, f_INTEGER_ARRAY), l_i), jm_toString, []))], []),
        ret(idx(fld(this, f_STRING_ARRAY), l_i))]).

