% Generated Code Do Not Modify

jclass('JcNullThread', 'JObject', [], [], ['NULL_THREAD' = null], 'org.allbinary.thread', class).

jmethod('JcNullThread', s, jclinit, [],
    [nop,
        set(sf('JcNullThread', 'NULL_THREAD'), new('JcThread', []))]).

jmethod('JcNullThread', s, jnew, [],
    [ret(alloc('JcNullThread', jinit_JcNullThread, [], false))]).

jmethod('JcNullThread', i, jinit_JcNullThread, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

