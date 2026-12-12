% Generated Code Do Not Modify

jclass('JcRectangleFactory', 'JObject', [], [], ['SINGLETON' = null, 'ARRAY_OF_ARRAYS' = null], 'org.allbinary.graphics', class).

jmethod('JcRectangleFactory', s, jclinit, [],
    [nop,
        set(sf('JcRectangleFactory', 'SINGLETON'), new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), 0, 0])),
        set(sf('JcRectangleFactory', 'ARRAY_OF_ARRAYS'), newarr([0, 0], null))]).

jmethod('JcRectangleFactory', s, jnew, [],
    [ret(alloc('JcRectangleFactory', jinit_JcRectangleFactory, [], false))]).

jmethod('JcRectangleFactory', i, jinit_JcRectangleFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

