% Generated Code Do Not Modify

jclass('JcLocationPaintable', 'JObject', ['JcLocationPaintableInterface'], [], ['instance' = null], 'org.allbinary.graphics.paint', class).

jmethod('JcLocationPaintable', s, jclinit, [],
    [nop,
        set(sf('JcLocationPaintable', 'instance'), new('JcLocationPaintable', []))]).

jmethod('JcLocationPaintable', s, jnew, [],
    [ret(alloc('JcLocationPaintable', jinit_JcLocationPaintable, [], false))]).

jmethod('JcLocationPaintable', i, jinit_JcLocationPaintable, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLocationPaintable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLocationPaintable', 'instance'))]).

    
jmethod('JcLocationPaintable', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop]).

