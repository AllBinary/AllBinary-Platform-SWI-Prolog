% Generated Code Do Not Modify

jclass('JcStatePaintableFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.paint', class).

jmethod('JcStatePaintableFactory', s, jclinit, [],
    [nop,
        set(sf('JcStatePaintableFactory', 'instance'), new('JcStatePaintable', []))]).

jmethod('JcStatePaintableFactory', s, jnew, [],
    [ret(alloc('JcStatePaintableFactory', jinit_JcStatePaintableFactory, [], false))]).

jmethod('JcStatePaintableFactory', i, jinit_JcStatePaintableFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStatePaintableFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStatePaintableFactory', 'instance'))]).

