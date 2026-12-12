% Generated Code Do Not Modify

jclass('JcStringComparator', 'JObject', ['JcComparator'], [], [], 'org.allbinary.logic.control.sort', class).

jmethod('JcStringComparator', s, jclinit, [],
    [nop]).

    
jmethod('JcStringComparator', s, jnew, [],
    [ret(alloc('JcStringComparator', jinit_JcStringComparator, [], false))]).

jmethod('JcStringComparator', i, jinit_JcStringComparator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStringComparator', i, jm_compare, [l_anyType, l_object2],
    [nop,
        local(l_string, l_anyType),
        local(l_string2, l_object2),
        ret(send(l_string, jm_compareTo, [l_string2]))]).

