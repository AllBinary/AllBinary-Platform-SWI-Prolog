% Generated Code Do Not Modify

jclass('JcPrimitiveLongSingleton', 'JObject', [], [f_UNK = null, f_NUMBER_ARRAY = null, f_NUMBER_CHAR_ARRAY = null, f_NUMBER_CHAR_ARRAYS = null, f_ZERO = null], ['instance' = null], 'org.allbinary.logic.math', class).

jmethod('JcPrimitiveLongSingleton', s, jclinit, [],
    [nop,
        set(sf('JcPrimitiveLongSingleton', 'instance'), new('JcPrimitiveLongSingleton', []))]).

jmethod('JcPrimitiveLongSingleton', s, jnew, [],
    [ret(alloc('JcPrimitiveLongSingleton', jinit_JcPrimitiveLongSingleton, [], false))]).

jmethod('JcPrimitiveLongSingleton', i, jinit_JcPrimitiveLongSingleton, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_UNK), arr([85, 110, 107])),
        set(fld(this, f_NUMBER_ARRAY), arr([0, 1, 2, 3, 4, 5, 6, 7, 8, 9])),
        set(fld(this, f_NUMBER_CHAR_ARRAY), arr([48, 49, 50, 51, 52, 53, 54, 55, 56, 57])),
        set(fld(this, f_NUMBER_CHAR_ARRAYS), arr([arr([48]), arr([49]), arr([50]), arr([51]), arr([52]), arr([53]), arr([54]), arr([55]), arr([56]), arr([57])])),
        set(fld(this, f_ZERO), arr([idx(fld(this, f_NUMBER_CHAR_ARRAY), 0)]))]).

    
jmethod('JcPrimitiveLongSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPrimitiveLongSingleton', 'instance'))]).

    
jmethod('JcPrimitiveLongSingleton', i, jm_getNumberFromChar, [l_numberAsChar],
    [nop,
        local(l_size, alen(fld(this, f_NUMBER_CHAR_ARRAY))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(eq(idx(fld(this, f_NUMBER_CHAR_ARRAY), l_index), l_numberAsChar), [
                ret(idx(fld(this, f_NUMBER_ARRAY), l_index))], [])]),
        throw(new('JcException', [send(sendh(send(new('JcStringMaker', []), jm_append, ["numberAsChar was not in array: "]), jm_appendchar, [l_numberAsChar], ['C']), jm_toString, [])]))]).

