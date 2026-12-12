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
        local(l_sourceWidth, send(l_image, jm_getWidth, [])),
        local(l_sourceHeight, send(l_image, jm_getHeight, [])),
        local(l_originalData, newarr([bin(i, mul, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []))], 0)),
        do(send(l_image, jm_getRGB, [l_originalData, 0, send(l_image, jm_getWidth, []), 0, 0, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, [])])),
        local(l_scaledData, newarr([bin(i, mul, l_width, l_height)], 0)),
        local(l_heightRatioFactor, bin(i, div, bin(i, mul, 8, l_sourceHeight), l_height)),
        local(l_widthRatioFactor, bin(i, div, bin(i, mul, 8, l_sourceWidth), l_width)),
        local(l_scaledIndex, bin(i, sub, alen(l_scaledData), 1)),
        local(l_dx, 0),
        local(l_dy, 0),
        for([local(l_index, l_height)], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_dy, bin(i, shr, bin(i, mul, l_index, l_heightRatioFactor), 3)),
            for([local(l_index2, l_width)], cmp(ge, pre(l_index2, i, -1), 0), [], [
                set(l_dx, bin(i, shr, bin(i, mul, l_index2, l_widthRatioFactor), 3)),
                set(idx(l_scaledData, post(l_scaledIndex, i, -1)), idx(l_originalData, bin(i, add, bin(i, mul, l_sourceWidth, l_dy), l_dx)))])]),
        local(l_scaledImage, scall('JcImage', jm_createRGBImage, [l_scaledData, l_width, l_height, true])),
        ret(l_scaledImage)]).

