% Generated Code Do Not Modify

jclass('JcPaintableToImageUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.image', class).

jmethod('JcPaintableToImageUtil', s, jclinit, [],
    [nop,
        set(sf('JcPaintableToImageUtil', 'instance'), new('JcPaintableToImageUtil', []))]).

jmethod('JcPaintableToImageUtil', s, jnew, [],
    [ret(alloc('JcPaintableToImageUtil', jinit_JcPaintableToImageUtil, [], false))]).

jmethod('JcPaintableToImageUtil', i, jinit_JcPaintableToImageUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPaintableToImageUtil', s, jm_getImage, [l_paintableInterface, l_width, l_height],
    [nop,
        local(l_image, send(scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), jm_get, [send(send(sf('JcPaintableToImageUtil', 'instance'), jm_getClass, []), jm_getName, []), l_width, l_height])),
        local(l_graphics, send(l_image, jm_getGraphics, [])),
        do(send(l_paintableInterface, jm_paint, [l_graphics])),
        ret(l_image)]).

