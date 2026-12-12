% Generated Code Do Not Modify

jclass('JcModelViewProjection', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcModelViewProjection', s, jclinit, [],
    [nop,
        set(sf('JcModelViewProjection', 'instance'), new('JcModelViewProjection', []))]).

jmethod('JcModelViewProjection', s, jnew, [],
    [ret(alloc('JcModelViewProjection', jinit_JcModelViewProjection, [], false))]).

jmethod('JcModelViewProjection', i, jinit_JcModelViewProjection, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcModelViewProjection', s, jm_getInstance, [],
    [nop,
        ret(sf('JcModelViewProjection', 'instance'))]).

    
jmethod('JcModelViewProjection', i, jm_get, [],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_FLOAT_ARRAY))]).

