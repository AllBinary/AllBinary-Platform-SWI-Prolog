% Generated Code Do Not Modify

jclass('JcImageJ2MEScaleUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageJ2MEScaleUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageJ2MEScaleUtil', 'instance'), new('JcImageJ2MEScaleUtil', []))]).

    
jmethod('JcImageJ2MEScaleUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageJ2MEScaleUtil', 'instance'))]).

    
jmethod('JcImageJ2MEScaleUtil', s, jnew, [],
    [ret(alloc('JcImageJ2MEScaleUtil', jinit_JcImageJ2MEScaleUtil, [], false))]).

jmethod('JcImageJ2MEScaleUtil', i, jinit_JcImageJ2MEScaleUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageJ2MEScaleUtil', i, jm_scaleArray, [l_images, l_width, l_height],
    [nop,
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_images)), [do(pre(l_index, i, 1))], [
            local(l_image, idx(l_images, l_index)),
            set(idx(l_images, l_index), send(scall('JcImageScaleUtil', jm_getInstance, []), jm_createImage2, [scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), l_image, bin(d, div, conv(d, l_width), 2.0), conv(d, send(l_image, jm_getWidth, [])), conv(d, l_height), conv(d, send(l_image, jm_getHeight, [])), false]))]),
        ret(l_images)]).

    
jmethod('JcImageJ2MEScaleUtil', i, jm_scale, [l_image, l_width, l_height],
    [nop,
        ret(send(scall('JcImageScaleUtil', jm_getInstance, []), jm_createImage2, [scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), l_image, conv(d, l_width), conv(d, send(l_image, jm_getWidth, [])), conv(d, l_height), conv(d, send(l_image, jm_getHeight, [])), false]))]).

