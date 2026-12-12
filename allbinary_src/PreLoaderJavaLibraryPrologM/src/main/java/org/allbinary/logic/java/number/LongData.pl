% Generated Code Do Not Modify

jclass('JcLongData', 'JObject', [], [], ['MAX_LONG_LENGTH' = 0], 'org.allbinary.logic.java.number', class).

jmethod('JcLongData', s, jclinit, [],
    [nop,
        set(sf('JcLongData', 'MAX_LONG_LENGTH'), send(send(sf('JcLong', 'MAX_VALUE'), jm_toString, []), jm_length, []))]).

    
jmethod('JcLongData', s, jnew, [],
    [ret(alloc('JcLongData', jinit_JcLongData, [], false))]).

jmethod('JcLongData', i, jinit_JcLongData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

