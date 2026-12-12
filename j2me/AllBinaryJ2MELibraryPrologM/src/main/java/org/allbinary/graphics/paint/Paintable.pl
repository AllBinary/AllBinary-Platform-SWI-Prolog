% Generated Code Do Not Modify

jclass('JcPaintable', 'JObject', ['JcPaintableInterface'], [], [], 'org.allbinary.graphics.paint', class).

jmethod('JcPaintable', s, jclinit, [],
    [nop]).

jmethod('JcPaintable', s, jnew, [],
    [ret(alloc('JcPaintable', jinit_JcPaintable, [], false))]).

jmethod('JcPaintable', i, jinit_JcPaintable, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPaintable', i, jm_setBasicColorP, [l_basicColor],
    [nop]).

    
jmethod('JcPaintable', i, jm_paint, [l_graphics],
    [nop]).

    
jmethod('JcPaintable', i, jm_paintThreed, [l_graphics],
    [nop]).

