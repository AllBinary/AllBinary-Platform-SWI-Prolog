% Generated Code Do Not Modify

jclass('JcE', 'JObject', [], [], ['e' = null], 'org.allbinary.graph', class).

jmethod('JcE', s, jclinit, [],
    [nop,
        set(sf('JcE', 'e'), new('JcE', []))]).

jmethod('JcE', s, jnew, [],
    [ret(alloc('JcE', jinit_JcE, [], false))]).

jmethod('JcE', i, jinit_JcE, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcE', i, jm_newInstance, [],
    [nop,
        ret(sf('JcE', 'e'))]).

