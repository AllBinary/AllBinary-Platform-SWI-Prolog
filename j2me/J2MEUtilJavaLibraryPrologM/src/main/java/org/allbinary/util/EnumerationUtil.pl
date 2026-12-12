% Generated Code Do Not Modify

jclass('JcEnumerationUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.util', class).

jmethod('JcEnumerationUtil', s, jclinit, [],
    [nop,
        set(sf('JcEnumerationUtil', 'instance'), new('JcEnumerationUtil', []))]).

jmethod('JcEnumerationUtil', s, jnew, [],
    [ret(alloc('JcEnumerationUtil', jinit_JcEnumerationUtil, [], false))]).

jmethod('JcEnumerationUtil', i, jinit_JcEnumerationUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcEnumerationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcEnumerationUtil', 'instance'))]).

    
jmethod('JcEnumerationUtil', i, jm_hasMoreElements, [l_enumeration],
    [nop,
        ret(send(l_enumeration, jm_hasMoreElements, []))]).

    
jmethod('JcEnumerationUtil', i, jm_nextElement, [l_enumeration],
    [nop,
        ret(send(l_enumeration, jm_nextElement, []))]).

    
jmethod('JcEnumerationUtil', i, jm_getAsArray, [l_enumeration],
    [nop,
        local(l_basicArrayList, new('JcBasicArrayListD', [])),
        while(send(this, jm_hasMoreElements, [l_enumeration]), [
            do(send(l_basicArrayList, jm_add, [send(this, jm_nextElement, [l_enumeration])]))]),
        ret(send(l_basicArrayList, jm_toArray, []))]).

