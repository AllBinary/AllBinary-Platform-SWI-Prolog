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
        local(l_scaledImages, newarr([alen(l_images)], null)),
        for([local(l_index, alen(l_images))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(idx(l_scaledImages, l_index), send(this, jm_scale, [idx(l_images, l_index), l_width, l_height]))]),
        ret(l_scaledImages)]).

    
jmethod('JcImageJ2MEScaleUtil', i, jm_scale, [l_image, l_width, l_height],
    [nop,
        local(l_scaledImage, send(scall('JcImageCopyUtil', jm_getInstance, []), jm_createImageWH, [l_image, l_width, l_height, true])),
        ret(l_scaledImage)]).

