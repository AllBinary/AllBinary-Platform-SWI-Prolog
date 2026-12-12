% Generated Code Do Not Modify

jclass('JcImageCreationUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageCreationUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageCreationUtil', 'instance'), new('JcImageCreationUtil', []))]).

    
jmethod('JcImageCreationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageCreationUtil', 'instance'))]).

    
jmethod('JcImageCreationUtil', s, jnew, [],
    [ret(alloc('JcImageCreationUtil', jinit_JcImageCreationUtil, [], false))]).

jmethod('JcImageCreationUtil', i, jinit_JcImageCreationUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageCreationUtil', i, jm_createImageWH, [l_width, l_height],
    [nop,
        local(l_image, send(scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), jm_get, [send(send(this, jm_getClass, []), jm_getName, []), l_width, l_height])),
        ret(l_image)]).

    
jmethod('JcImageCreationUtil', i, jm_createImage, [l_width, l_height, l_maxScaleX, l_maxScaleY],
    [nop,
        local(l_image, send(scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), jm_get, [send(send(this, jm_getClass, []), jm_getName, []), bin(i, add, conv(i, bin(d, mul, conv(d, l_width), l_maxScaleX)), 1), bin(i, add, conv(i, bin(d, mul, conv(d, l_height), l_maxScaleY)), 1)])),
        ret(l_image)]).

