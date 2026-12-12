% Generated Code Do Not Modify

jclass('JcFullScreenPaintableFactory', 'JObject', [], [f_paintable = null], ['instance' = null], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcFullScreenPaintableFactory', s, jclinit, [],
    [nop,
        set(sf('JcFullScreenPaintableFactory', 'instance'), new('JcFullScreenPaintableFactory', []))]).

jmethod('JcFullScreenPaintableFactory', s, jnew, [],
    [ret(alloc('JcFullScreenPaintableFactory', jinit_JcFullScreenPaintableFactory, [], false))]).

jmethod('JcFullScreenPaintableFactory', i, jinit_JcFullScreenPaintableFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_paintable), scall('JcFullScreenPaintable', jm_getInstance, []))]).

    
jmethod('JcFullScreenPaintableFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFullScreenPaintableFactory', 'instance'))]).

