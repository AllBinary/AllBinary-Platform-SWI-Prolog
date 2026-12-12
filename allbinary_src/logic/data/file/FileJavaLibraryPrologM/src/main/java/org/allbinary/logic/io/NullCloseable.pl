% Generated Code Do Not Modify

jclass('JcNullCloseable', 'JObject', ['JcCloseable'], [], ['NULL_CLOSEABLE' = null], 'org.allbinary.logic.io', class).

jmethod('JcNullCloseable', s, jclinit, [],
    [nop,
        set(sf('JcNullCloseable', 'NULL_CLOSEABLE'), new('JcNullCloseable', []))]).

jmethod('JcNullCloseable', s, jnew, [],
    [ret(alloc('JcNullCloseable', jinit_JcNullCloseable, [], false))]).

jmethod('JcNullCloseable', i, jinit_JcNullCloseable, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullCloseable', i, jm_close, [],
    [nop]).

