% Generated Code Do Not Modify

jclass('JcImageToRotationImageArrayUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageToRotationImageArrayUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageToRotationImageArrayUtil', 'instance'), new('JcImageToRotationImageArrayUtil', []))]).

    
jmethod('JcImageToRotationImageArrayUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageToRotationImageArrayUtil', 'instance'))]).

    
jmethod('JcImageToRotationImageArrayUtil', s, jnew, [],
    [ret(alloc('JcImageToRotationImageArrayUtil', jinit_JcImageToRotationImageArrayUtil, [], false))]).

jmethod('JcImageToRotationImageArrayUtil', i, jinit_JcImageToRotationImageArrayUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageToRotationImageArrayUtil', i, jm_generate, [l_image, l_angleIncrement, l_totalAngle],
    [nop,
        local(l_imageRotationUtil, scall('JcImageRotationUtil', jm_getInstance, [])),
        local(l_totalFrames, bin(i, div, l_totalAngle, l_angleIncrement)),
        local(l_imageArray, newarr([l_totalFrames], null)),
        set(idx(l_imageArray, 0), l_image),
        for([local(l_index, 1)], cmp(lt, l_index, l_totalFrames), [do(pre(l_index, i, 1))], [
            set(idx(l_imageArray, l_index), send(l_imageRotationUtil, jm_createRotatedImage, [l_image, bin(i, mul, l_index, l_angleIncrement)]))]),
        ret(l_imageArray)]).

