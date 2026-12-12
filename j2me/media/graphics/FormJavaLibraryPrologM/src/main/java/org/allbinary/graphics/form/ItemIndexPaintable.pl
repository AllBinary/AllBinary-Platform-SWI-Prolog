% Generated Code Do Not Modify

jclass('JcItemIndexPaintable', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.form', class).

jmethod('JcItemIndexPaintable', s, jclinit, [],
    [nop,
        set(sf('JcItemIndexPaintable', 'instance'), new('JcItemIndexPaintable', []))]).

jmethod('JcItemIndexPaintable', s, jnew, [],
    [ret(alloc('JcItemIndexPaintable', jinit_JcItemIndexPaintable, [], false))]).

jmethod('JcItemIndexPaintable', i, jinit_JcItemIndexPaintable, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcItemIndexPaintable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcItemIndexPaintable', 'instance'))]).

    
jmethod('JcItemIndexPaintable', i, jm_paint, [l_graphics, l_index, l_item, l_dx, l_dy],
    [nop,
        ret(0)]).

