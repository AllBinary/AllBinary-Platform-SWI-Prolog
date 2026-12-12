% Generated Code Do Not Modify

jclass('JcMoney', 'JObject', [], [f_units = null, f_DEFAULT_CURRENCY = null], [], 'org.allbinary.business.user.commerce.money', class).

jmethod('JcMoney', s, jclinit, [],
    [nop]).

    
jmethod('JcMoney', s, jnew, [l_money],
    [ret(alloc('JcMoney', jinit_JcMoney, [l_money], false))]).

jmethod('JcMoney', i, jinit_JcMoney, [l_money],
    [ret(overload(this, [jinit_JcMoney__1, jinit_JcMoney__2, jinit_JcMoney__3], [['L:JcMoney'], ['T'], ['J']], [l_money]))]).

jmethod('JcMoney', i, jinit_JcMoney__1, [l_money],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DEFAULT_CURRENCY), "USD"),
        set(fld(this, f_units), send(l_money, jm_getUnits, []))]).

    
jmethod('JcMoney', s, jnew, [],
    [ret(alloc('JcMoney', jinit_JcMoney, [], false))]).

jmethod('JcMoney', i, jinit_JcMoney, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DEFAULT_CURRENCY), "USD"),
        set(fld(this, f_units), 0)]).

    
jmethod('JcMoney', i, jinit_JcMoney__2, [l_usDollarStr],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DEFAULT_CURRENCY), "USD"),
        if(and(ne(l_usDollarStr, null), send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isNumber, [l_usDollarStr])), [
            set(fld(this, f_units), send(this, jm_convertUsdToUnits, [l_usDollarStr]))], [])]).

    
jmethod('JcMoney', i, jinit_JcMoney__3, [l_units],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DEFAULT_CURRENCY), "USD"),
        set(fld(this, f_units), l_units)]).

    
jmethod('JcMoney', i, jm_isValid, [],
    [nop,
        if(and(and(ne(fld(this, f_units), null), cmp(gt, send(fld(this, f_units), jm_longValue, []), 0)), cmp(lt, send(fld(this, f_units), jm_longValue, []), sf('JcLong', 'MAX_VALUE'))), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcMoney', i, jm_add, [l_moreMoney],
    [ret(overload(this, [jm_add__1, jm_add__2], [['L:JcMoney'], ['T']], [l_moreMoney]))]).

jmethod('JcMoney', i, jm_add__1, [l_moreMoney],
    [nop,
        do(send(this, jm_add, [send(l_moreMoney, jm_toString, [])]))]).

    
jmethod('JcMoney', i, jm_add__2, [l_usDollarStr],
    [nop,
        set(fld(this, f_units), bin(l, add, send(fld(this, f_units), jm_longValue, []), send(this, jm_convertUsdToUnits, [l_usDollarStr])))]).

    
jmethod('JcMoney', i, jm_subtract, [l_usDollarStr],
    [nop,
        set(fld(this, f_units), bin(l, sub, send(fld(this, f_units), jm_longValue, []), send(this, jm_convertUsdToUnits, [l_usDollarStr])))]).

    
jmethod('JcMoney', i, jm_multiply, [l_multiplier],
    [ret(overload(this, [jm_multiply__1, jm_multiply__2], [['L:JcFloat'], ['I']], [l_multiplier]))]).

jmethod('JcMoney', i, jm_multiply__1, [l_multiplier],
    [nop,
        set(fld(this, f_units), send(bin(d, mul, conv(d, send(fld(this, f_units), jm_longValue, [])), send(l_multiplier, jm_floatValue, [])), jm_longValue, []))]).

    
jmethod('JcMoney', i, jm_multiply__2, [l_multiplier],
    [nop,
        set(fld(this, f_units), bin(l, mul, send(fld(this, f_units), jm_longValue, []), conv(l, l_multiplier)))]).

    
jmethod('JcMoney', i, jm_convertUnitsTo, [l_currency],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        if(eq(send(l_currency, jm_compareTo, [fld(this, f_DEFAULT_CURRENCY)]), 0), [
            local(l_dollar, bin(l, div, send(fld(this, f_units), jm_longValue, []), 100)),
            local(l_cents, bin(l, sub, send(fld(this, f_units), jm_longValue, []), bin(l, mul, l_dollar, 100))),
            do(send(l_stringBuffer, jm_append, [send(l_dollar, jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
            if(cmp(lt, l_cents, 10), [
                do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)]))], []),
            do(send(l_stringBuffer, jm_append, [send(l_cents, jm_toString, [])]))], []),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcMoney', i, jm_convertUsdToUnits, [l_usDollarStr],
    [nop,
        local(l_localUnit, 0),
        local(l_index, send(l_usDollarStr, jm_indexOf, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_dollarStr, fld(l_stringUtil, f_EMPTY_STRING)),
        local(l_centsStr, fld(l_stringUtil, f_EMPTY_STRING)),
        if(cmp(lt, l_index, 1), [
            set(l_dollarStr, rt(newString, [l_usDollarStr])),
            set(l_centsStr, "00")], [
            set(l_dollarStr, rt(newString, [send(l_usDollarStr, jm_substring, [0, l_index])])),
            set(l_centsStr, rt(newString, [send(l_usDollarStr, jm_substring, [bin(i, add, l_index, 1)])]))]),
        set(l_localUnit, send(bin(l, mul, send(l_dollarStr, jm_longValue, []), 100), jm_longValue, [])),
        set(l_localUnit, bin(l, add, l_localUnit, send(l_centsStr, jm_longValue, []))),
        ret(l_localUnit)]).

    
jmethod('JcMoney', i, jm_getUnits, [],
    [nop,
        ret(send(fld(this, f_units), jm_longValue, []))]).

    
jmethod('JcMoney', i, jm_getUnitsLong, [],
    [nop,
        ret(fld(this, f_units))]).

    
jmethod('JcMoney', i, jm_toString, [],
    [nop,
        ret(rt(newString, [send(this, jm_convertUnitsTo, [fld(this, f_DEFAULT_CURRENCY)])]))]).

