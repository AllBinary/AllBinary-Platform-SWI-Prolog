% Generated Code Do Not Modify

jclass('JcAnimationFrameToImageUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.image', class).

jmethod('JcAnimationFrameToImageUtil', s, jclinit, [],
    [nop,
        set(sf('JcAnimationFrameToImageUtil', 'instance'), new('JcAnimationFrameToImageUtil', []))]).

jmethod('JcAnimationFrameToImageUtil', s, jnew, [],
    [ret(alloc('JcAnimationFrameToImageUtil', jinit_JcAnimationFrameToImageUtil, [], false))]).

jmethod('JcAnimationFrameToImageUtil', i, jinit_JcAnimationFrameToImageUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAnimationFrameToImageUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAnimationFrameToImageUtil', 'instance'))]).

    
jmethod('JcAnimationFrameToImageUtil', i, jm_getInstanceTranslate, [l_width, l_height, l_animationInterface],
    [nop,
        local(l_image, send(scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), jm_get, [send(send(sf('JcAnimationFrameToImageUtil', 'instance'), jm_getClass, []), jm_getName, []), bin(i, shr, bin(i, mul, l_width, 3), 1), bin(i, shr, bin(i, mul, l_height, 3), 1)])),
        local(l_graphics, send(l_image, jm_getGraphics, [])),
        local(l_tranlateX, bin(i, shr, l_width, 2)),
        local(l_tranlateY, bin(i, shr, l_height, 2)),
        do(send(l_graphics, jm_translate, [l_tranlateX, l_tranlateY])),
        do(send(l_animationInterface, jm_paintXY, [l_graphics, 0, 0])),
        do(send(l_graphics, jm_translate, [neg(i, l_tranlateX), neg(i, l_tranlateY)])),
        ret(l_image)]).

    
jmethod('JcAnimationFrameToImageUtil', i, jm_getInstanceWH, [l_width, l_height, l_animationInterface],
    [nop,
        local(l_image, send(scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), jm_get, [send(send(sf('JcAnimationFrameToImageUtil', 'instance'), jm_getClass, []), jm_getName, []), l_width, l_height])),
        local(l_graphics, send(l_image, jm_getGraphics, [])),
        do(send(l_animationInterface, jm_paintXY, [l_graphics, 0, 0])),
        ret(l_image)]).

