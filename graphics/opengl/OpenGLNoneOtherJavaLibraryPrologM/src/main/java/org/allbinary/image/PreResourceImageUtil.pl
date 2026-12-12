% Generated Code Do Not Modify

jclass('JcPreResourceImageUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.image', class).

jmethod('JcPreResourceImageUtil', s, jclinit, [],
    [nop,
        set(sf('JcPreResourceImageUtil', 'instance'), new('JcPreResourceImageUtil', []))]).

jmethod('JcPreResourceImageUtil', s, jnew, [],
    [ret(alloc('JcPreResourceImageUtil', jinit_JcPreResourceImageUtil, [], false))]).

jmethod('JcPreResourceImageUtil', i, jinit_JcPreResourceImageUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPreResourceImageUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPreResourceImageUtil', 'instance'))]).

    
jmethod('JcPreResourceImageUtil', i, jm_encapsulate, [l_image],
    [nop,
        ret(l_image)]).

    
jmethod('JcPreResourceImageUtil', i, jm_updateGL, [l_gl, l_image],
    [nop]).

    
jmethod('JcPreResourceImageUtil', i, jm_update, [l_graphics, l_image],
    [nop]).

