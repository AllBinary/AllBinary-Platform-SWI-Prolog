% Generated Code Do Not Modify

jclass('JcAboutPaintableFactory', 'JObject', [], [f_paintableArray = null], ['instance' = null], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcAboutPaintableFactory', s, jclinit, [],
    [nop,
        set(sf('JcAboutPaintableFactory', 'instance'), new('JcAboutPaintableFactory', []))]).

jmethod('JcAboutPaintableFactory', s, jnew, [],
    [ret(alloc('JcAboutPaintableFactory', jinit_JcAboutPaintableFactory, [], false))]).

jmethod('JcAboutPaintableFactory', i, jinit_JcAboutPaintableFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_paintableArray), arr([scall('JcNullPaintable', jm_getInstance, [])]))]).

    
jmethod('JcAboutPaintableFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAboutPaintableFactory', 'instance'))]).

