% Generated Code Do Not Modify

jclass('JcSmallIntegerSingletonFactory', 'JObject', [], [f_NEGATIVE_MAX = 0, f_POSITIVE_MAX = 0, f_INTEGER_ARRAY = null, f_STRING_ARRAY = null, f_MIN = 0, f_lastMin = 0, f_lastNegativeMin = 0], ['instance' = null], 'org.allbinary.logic.math', class).

jmethod('JcSmallIntegerSingletonFactory', s, jclinit, [],
    [nop,
        set(sf('JcSmallIntegerSingletonFactory', 'instance'), new('JcSmallIntegerSingletonFactory', []))]).

    
jmethod('JcSmallIntegerSingletonFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSmallIntegerSingletonFactory', 'instance'))]).

    
jmethod('JcSmallIntegerSingletonFactory', i, jm_getMin, [],
    [nop,
        local(l_minAllowed, send(this, jm_getMinAllowed, [])),
        if(cmp(le, fld(this, f_MIN), l_minAllowed), [
            if(scall('JcJ2MEUtil', jm_isJ2ME, []), [], [
                if(scall('JcAndroidUtil', jm_isAndroid, []), [
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                do(send(l_logUtil, jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Android InputFactory was initialized before GameMidlet: "]), jm_appendint, [fld(this, f_MIN)]), jm_toString, []), this, "getMin"])),
                do(send(this, jm_initWithRange, [0x291, 6]))], [
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                do(send(l_logUtil, jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: "]), jm_appendint, [fld(this, f_MIN)]), jm_toString, []), this, "getMin"])),
                do(send(this, jm_initWithRange, [0x2D0, 6]))])])], []),
        if(cmp(le, fld(this, f_MIN), l_minAllowed), [
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, ["This means you loaded the InputFactory before determining the platform input size requirements.", this, "getMin", new('JcException', [])]))], []),
        ret(fld(this, f_MIN))]).

    
jmethod('JcSmallIntegerSingletonFactory', i, jm_getMinAllowed, [],
    [nop,
        if(scall('JcJ2MEUtil', jm_isJ2ME, []), [
            ret(0)], [
            if(scall('JcAndroidUtil', jm_isAndroid, []), [
                ret(0x101)], [
                ret(23)])])]).

    
jmethod('JcSmallIntegerSingletonFactory', i, jm_initWithRange, [l_value, l_negativeValue],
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

    
jmethod('JcSmallIntegerSingletonFactory', i, jm_init, [],
    [nop,
        if(or(cmp(lt, fld(this, f_lastMin), fld(this, f_POSITIVE_MAX)), cmp(lt, fld(this, f_lastNegativeMin), fld(this, f_NEGATIVE_MAX))), [
            for([local(l_index, bin(i, sub, fld(this, f_POSITIVE_MAX), 1))], cmp(ge, l_index, fld(this, f_lastMin)), [do(pre(l_index, i, -1))], [
                set(idx(fld(this, f_INTEGER_ARRAY), bin(i, add, l_index, fld(this, f_NEGATIVE_MAX))), l_index)]),
            for([local(l_index, bin(i, sub, fld(this, f_NEGATIVE_MAX), 1))], cmp(ge, l_index, fld(this, f_lastNegativeMin)), [do(pre(l_index, i, -1))], [
                set(idx(fld(this, f_INTEGER_ARRAY), l_index), neg(i, l_index))]),
            set(fld(this, f_lastMin), fld(this, f_POSITIVE_MAX)),
            set(fld(this, f_MIN), fld(this, f_lastMin)),
            set(fld(this, f_lastNegativeMin), fld(this, f_NEGATIVE_MAX))], [])]).

    
jmethod('JcSmallIntegerSingletonFactory', s, jnew, [],
    [ret(alloc('JcSmallIntegerSingletonFactory', jinit_JcSmallIntegerSingletonFactory, [], false))]).

jmethod('JcSmallIntegerSingletonFactory', i, jinit_JcSmallIntegerSingletonFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NEGATIVE_MAX), 500),
        set(fld(this, f_POSITIVE_MAX), 0x2D1),
        set(fld(this, f_INTEGER_ARRAY), newarr([bin(i, add, fld(this, f_NEGATIVE_MAX), fld(this, f_POSITIVE_MAX))], null)),
        set(fld(this, f_STRING_ARRAY), newarr([bin(i, add, fld(this, f_NEGATIVE_MAX), fld(this, f_POSITIVE_MAX))], null)),
        set(fld(this, f_MIN), 0),
        set(fld(this, f_lastMin), 0),
        set(fld(this, f_lastNegativeMin), 0),
        do(send(this, jm_initWithRange, [23, 0]))]).

    
jmethod('JcSmallIntegerSingletonFactory', i, jm_getAt, [l_index],
    [nop,
        ret(idx(fld(this, f_INTEGER_ARRAY), bin(i, add, l_index, fld(this, f_NEGATIVE_MAX))))]).

    
jmethod('JcSmallIntegerSingletonFactory', i, jm_getAtNoThrow, [l_index],
    [nop,
        if(cmp(gt, bin(i, add, l_index, fld(this, f_NEGATIVE_MAX)), bin(i, sub, alen(fld(this, f_INTEGER_ARRAY)), 1)), [
            ret(idx(fld(this, f_INTEGER_ARRAY), bin(i, add, neg(i, 1), fld(this, f_NEGATIVE_MAX))))], []),
        ret(idx(fld(this, f_INTEGER_ARRAY), bin(i, add, l_index, fld(this, f_NEGATIVE_MAX))))]).

    
jmethod('JcSmallIntegerSingletonFactory', i, jm_createInstance, [l_index],
    [nop,
        local(l_integer, send(this, jm_getAt, [l_index])),
        if(eq(l_integer, null), [
            set(l_integer, l_index)], []),
        ret(l_integer)]).

    
jmethod('JcSmallIntegerSingletonFactory', i, jm_getString, [l_index],
    [nop,
        local(l_i, bin(i, add, l_index, fld(this, f_NEGATIVE_MAX))),
        if(eq(idx(fld(this, f_STRING_ARRAY), l_i), null), [
            set(idx(fld(this, f_STRING_ARRAY), l_i), send(idx(fld(this, f_INTEGER_ARRAY), l_i), jm_toString, []))], []),
        ret(idx(fld(this, f_STRING_ARRAY), l_i))]).

