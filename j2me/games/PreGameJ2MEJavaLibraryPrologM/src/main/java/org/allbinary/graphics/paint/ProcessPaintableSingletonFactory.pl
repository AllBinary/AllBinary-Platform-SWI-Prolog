% Generated Code Do Not Modify

jclass('JcProcessPaintableSingletonFactory', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.graphics.paint', class).

jmethod('JcProcessPaintableSingletonFactory', s, jclinit, [],
    [nop,
        set(sf('JcProcessPaintableSingletonFactory', 'SINGLETON'), new('JcProcessPaintable', []))]).

    
jmethod('JcProcessPaintableSingletonFactory', s, jnew, [],
    [ret(alloc('JcProcessPaintableSingletonFactory', jinit_JcProcessPaintableSingletonFactory, [], false))]).

jmethod('JcProcessPaintableSingletonFactory', i, jinit_JcProcessPaintableSingletonFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcProcessPaintableSingletonFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcProcessPaintableSingletonFactory', 'SINGLETON'))]).

