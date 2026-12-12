% Generated Code Do Not Modify

jclass('JcPaintableFactory', 'JObject', [], [], [], 'org.allbinary.graphics.paint', class).

jmethod('JcPaintableFactory', s, jclinit, [],
    [nop]).

jmethod('JcPaintableFactory', s, jnew, [],
    [ret(alloc('JcPaintableFactory', jinit_JcPaintableFactory, [], false))]).

jmethod('JcPaintableFactory', i, jinit_JcPaintableFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPaintableFactory', i, jm_getInstance, [],
    [nop,
        ret(scall('JcNullPaintable', jm_getInstance, []))]).

