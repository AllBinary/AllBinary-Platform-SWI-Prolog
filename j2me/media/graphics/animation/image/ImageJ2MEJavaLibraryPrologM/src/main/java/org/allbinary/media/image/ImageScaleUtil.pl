% Generated Code Do Not Modify

jclass('JcImageScaleUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageScaleUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageScaleUtil', 'instance'), new('JcImageScaleUtil', []))]).

    
jmethod('JcImageScaleUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageScaleUtil', 'instance'))]).

    
jmethod('JcImageScaleUtil', s, jnew, [],
    [ret(alloc('JcImageScaleUtil', jinit_JcImageScaleUtil, [], false))]).

jmethod('JcImageScaleUtil', i, jinit_JcImageScaleUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageScaleUtil', i, jm_createImage2, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached],
    [nop,
        ret(send(this, jm_createImage3, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, true]))]).

    
jmethod('JcImageScaleUtil', i, jm_createImage3, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable],
    [nop,
        ret(l_originalImage)]).

