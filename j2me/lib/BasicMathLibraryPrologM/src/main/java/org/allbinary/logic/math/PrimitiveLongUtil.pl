% Generated Code Do Not Modify

jclass('JcPrimitiveLongUtil', 'JObject', [], [f_logUtil = null, f_powerOfTen = 0, f_maxValue = 0, f_maxDigits = 0, f_charArray = null, f_currentTotalDigits = 0, f_primitiveLongSingleton = null], [], 'org.allbinary.logic.math', class).

jmethod('JcPrimitiveLongUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcPrimitiveLongUtil', s, jm_createPowerOfTen, [l_powerOfTen],
    [nop,
        local(l_primitiveLongUtil, new('JcPrimitiveLongUtil', [l_powerOfTen, fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)])),
        if(ne(bin(i, rem, l_powerOfTen, 10), 0), [
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), l_primitiveLongUtil, fld(l_commonStrings, f_CONSTRUCTOR), new('JcException', ["Max must be power of 10"])]))], []),
        ret(l_primitiveLongUtil)]).

    
jmethod('JcPrimitiveLongUtil', s, jnew, [l_powerOfTen, l_unused],
    [ret(alloc('JcPrimitiveLongUtil', jinit_JcPrimitiveLongUtil, [l_powerOfTen, l_unused], false))]).

jmethod('JcPrimitiveLongUtil', i, jinit_JcPrimitiveLongUtil, [l_powerOfTen, l_unused],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_primitiveLongSingleton), scall('JcPrimitiveLongSingleton', jm_getInstance, [])),
        set(fld(this, f_maxDigits), send(scall('JcMathUtil', jm_getInstance, []), jm_getTotalDigits, [l_powerOfTen])),
        set(fld(this, f_powerOfTen), l_powerOfTen),
        set(fld(this, f_maxValue), bin(i, sub, bin(i, mul, l_powerOfTen, 10), 1)),
        set(fld(this, f_charArray), newarr([fld(this, f_maxDigits)], 0))]).

    
jmethod('JcPrimitiveLongUtil', i, jm_getCharArray, [l_value],
    [nop,
        if(cmp(lt, l_value, 10), [
            do(send(this, jm_setCurrentTotalDigits, [1])),
            ret(idx(fld(fld(this, f_primitiveLongSingleton), f_NUMBER_CHAR_ARRAYS), l_value))], []),
        if(cmp(gt, l_value, fld(this, f_maxValue)), [
            do(send(this, jm_setCurrentTotalDigits, [3])),
            ret(fld(fld(this, f_primitiveLongSingleton), f_UNK))], []),
        local(l_index, 0),
        local(l_div, fld(this, f_powerOfTen)),
        local(l_lastValue, 0),
        while(cmp(ge, l_div, 1), [
            local(l_digit, bin(i, div, bin(i, sub, l_value, l_lastValue), l_div)),
            if(and(cmp(ge, l_digit, 0), cmp(lt, l_digit, 10)), [
                if(and(eq(l_digit, 0), eq(l_index, 0)), [], [
                    set(idx(fld(this, f_charArray), post(l_index, i, 1)), idx(fld(fld(this, f_primitiveLongSingleton), f_NUMBER_CHAR_ARRAY), l_digit))]),
                set(l_lastValue, bin(i, add, l_lastValue, bin(i, mul, l_digit, l_div)))], []),
            set(l_div, bin(i, div, l_div, 10))]),
        do(send(this, jm_setCurrentTotalDigits, [l_index])),
        ret(fld(this, f_charArray))]).

    
jmethod('JcPrimitiveLongUtil', i, jm_setCurrentTotalDigits, [l_currentTotalDigits],
    [nop,
        set(fld(this, f_currentTotalDigits), l_currentTotalDigits)]).

    
jmethod('JcPrimitiveLongUtil', i, jm_getCurrentTotalDigits, [],
    [nop,
        ret(fld(this, f_currentTotalDigits))]).

    
jmethod('JcPrimitiveLongUtil', i, jm_getMaxDigits, [],
    [nop,
        ret(fld(this, f_maxDigits))]).

