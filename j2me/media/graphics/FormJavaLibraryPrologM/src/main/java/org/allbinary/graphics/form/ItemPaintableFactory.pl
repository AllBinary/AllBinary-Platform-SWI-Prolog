% Generated Code Do Not Modify

jclass('JcItemPaintableFactory', 'JcItemPaintable', [], [], ['instance' = null], 'org.allbinary.graphics.form', class).

jmethod('JcItemPaintableFactory', s, jclinit, [],
    [nop,
        do(scall('JcItemPaintable', jclinit, [])),
        set(sf('JcItemPaintableFactory', 'instance'), new('JcItemPaintableFactory', []))]).

jmethod('JcItemPaintableFactory', s, jnew, [],
    [ret(alloc('JcItemPaintableFactory', jinit_JcItemPaintableFactory, [], false))]).

jmethod('JcItemPaintableFactory', i, jinit_JcItemPaintableFactory, [],
    [do(nv(this, 'JcItemPaintable', jinit_JcItemPaintable, []))]).

    
jmethod('JcItemPaintableFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcItemPaintableFactory', 'instance'))]).

    
jmethod('JcItemPaintableFactory', i, jm_getInstanceItemPaintable, [l_paintableForm],
    [nop,
        ret(sf('JcItemPaintableFactory', 'instance'))]).

