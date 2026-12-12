% Generated Code Do Not Modify

jclass('JcLongUtil', 'JObject', [], [], [], 'org.allbinary.logic.java.number', class).

jmethod('JcLongUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcLongUtil', s, jnew, [],
    [ret(alloc('JcLongUtil', jinit_JcLongUtil, [], false))]).

jmethod('JcLongUtil', i, jinit_JcLongUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLongUtil', s, jm_fillIn, [l_end],
    [nop,
        local(l_frameStringBuffer, new('JcStringMaker', [])),
        if(cmp(lt, send(l_frameStringBuffer, jm_length, []), sf('JcLongData', 'MAX_LONG_LENGTH')), [
            local(l_commonPhoneStrings, scall('JcCommonPhoneStrings', jm_getInstance, [])),
            local(l_size, bin(i, sub, sf('JcLongData', 'MAX_LONG_LENGTH'), send(l_frameStringBuffer, jm_length, []))),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_frameStringBuffer, jm_append, [fld(l_commonPhoneStrings, f_ZERO)]))])], []),
        do(send(l_frameStringBuffer, jm_append, [l_end])),
        ret(send(l_frameStringBuffer, jm_toString, []))]).

