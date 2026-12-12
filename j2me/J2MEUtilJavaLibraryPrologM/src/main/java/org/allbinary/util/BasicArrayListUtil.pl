% Generated Code Do Not Modify

jclass('JcBasicArrayListUtil', 'JObject', [], [f_NULL_ARRAY_OF_ARRAY = null, f_myRandomFactory = null, f_immutableInstance = null], ['instance' = null], 'org.allbinary.util', class).

jmethod('JcBasicArrayListUtil', s, jclinit, [],
    [nop,
        set(sf('JcBasicArrayListUtil', 'instance'), new('JcBasicArrayListUtil', []))]).

jmethod('JcBasicArrayListUtil', s, jnew, [],
    [ret(alloc('JcBasicArrayListUtil', jinit_JcBasicArrayListUtil, [], false))]).

jmethod('JcBasicArrayListUtil', i, jinit_JcBasicArrayListUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NULL_ARRAY_OF_ARRAY), newarr([0, 0], null)),
        set(fld(this, f_myRandomFactory), scall('JcMyRandomFactory', jm_getInstance, [])),
        set(fld(this, f_immutableInstance), new('JcImmutableBasicArrayList', ["Immutable", 0]))]).

    
jmethod('JcBasicArrayListUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicArrayListUtil', 'instance'))]).

    
jmethod('JcBasicArrayListUtil', i, jm_getRandom, [l_list],
    [nop,
        local(l_i_random, send(this, jm_getRandomIndex, [l_list])),
        ret(idx(fld(l_list, f_objectArray), l_i_random))]).

    
jmethod('JcBasicArrayListUtil', i, jm_getRandomIndex, [l_list],
    [nop,
        ret(send(fld(this, f_myRandomFactory), jm_getAbsoluteNextInt, [send(l_list, jm_size, [])]))]).

    
jmethod('JcBasicArrayListUtil', i, jm_reverse, [l_list],
    [nop,
        local(l_lastMinusOneIndex, bin(i, sub, send(l_list, jm_size, []), 2)),
        local(l_temp, null),
        local(l_size, bin(i, div, l_lastMinusOneIndex, 2)),
        local(l_secondSwapIndex, 0),
        for([local(l_index, 0)], cmp(le, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_secondSwapIndex, bin(i, sub, l_lastMinusOneIndex, l_index)),
            set(l_temp, send(l_list, jm_removeAt, [l_index])),
            do(send(l_list, jm_addAt, [l_index, send(l_list, jm_removeAt, [l_secondSwapIndex])])),
            do(send(l_list, jm_addAt, [bin(i, add, l_secondSwapIndex, 1), l_temp]))])]).

    
jmethod('JcBasicArrayListUtil', i, jm_log, [l_list],
    [nop,
        local(l_S_LABEL, " s: "),
        local(l_size, send(l_list, jm_size, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_TOTAL_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_size])),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_usedList, idx(fld(l_list, f_objectArray), l_index)),
            do(send(l_stringBuffer, jm_append, [l_S_LABEL])),
            do(send(l_stringBuffer, jm_appendint, [send(l_usedList, jm_size, [])]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcBasicArrayListUtil', i, jm_getImmutableInstance, [],
    [nop,
        ret(fld(this, f_immutableInstance))]).

    
jmethod('JcBasicArrayListUtil', s, jm_main, [l_args],
    [nop,
        local(l_commonPhoneStrings, scall('JcCommonPhoneStrings', jm_getInstance, [])),
        local(l_list, new('JcBasicArrayListD', [])),
        do(send(l_list, jm_add, [fld(l_commonPhoneStrings, f_ONE)])),
        do(send(l_list, jm_add, [fld(l_commonPhoneStrings, f_TWO)])),
        do(send(l_list, jm_add, [fld(l_commonPhoneStrings, f_THREE)])),
        do(send(l_list, jm_add, [fld(l_commonPhoneStrings, f_FOUR)])),
        do(send(l_list, jm_add, [fld(l_commonPhoneStrings, f_FIVE)])),
        do(send(l_list, jm_add, [fld(l_commonPhoneStrings, f_SIX)])),
        do(send(l_list, jm_add, [fld(l_commonPhoneStrings, f_SEVEN)])),
        do(send(l_list, jm_add, [fld(l_commonPhoneStrings, f_EIGHT)])),
        do(send(l_list, jm_add, [fld(l_commonPhoneStrings, f_NINE)])),
        do(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_reverse, [l_list])),
        do(rt(println, [str(send(l_list, jm_toString, []))]))]).

