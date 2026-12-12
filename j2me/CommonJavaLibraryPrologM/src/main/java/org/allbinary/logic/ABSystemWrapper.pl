% Generated Code Do Not Modify

jclass('JcABSystemWrapper', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic', class).

jmethod('JcABSystemWrapper', s, jclinit, [],
    [nop,
        set(sf('JcABSystemWrapper', 'instance'), new('JcABSystemWrapper', []))]).

jmethod('JcABSystemWrapper', s, jnew, [],
    [ret(alloc('JcABSystemWrapper', jinit_JcABSystemWrapper, [], false))]).

jmethod('JcABSystemWrapper', i, jinit_JcABSystemWrapper, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcABSystemWrapper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcABSystemWrapper', 'instance'))]).

    
jmethod('JcABSystemWrapper', i, jm_arraycopy, [l_src, l_srcPos, l_dest, l_destPos, l_length],
    [nop,
        do(rt(arraycopy, [l_src, l_srcPos, l_dest, l_destPos, l_length]))]).

    
jmethod('JcABSystemWrapper', i, jm_currentTimeMillis, [],
    [nop,
        ret(rt(currentTimeMillis, []))]).

