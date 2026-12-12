% Generated Code Do Not Modify

jclass('JcImageModifierUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageModifierUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageModifierUtil', 'instance'), new('JcImageModifierUtil', []))]).

jmethod('JcImageModifierUtil', s, jnew, [],
    [ret(alloc('JcImageModifierUtil', jinit_JcImageModifierUtil, [], false))]).

jmethod('JcImageModifierUtil', i, jinit_JcImageModifierUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageModifierUtil', s, jm_getInstanceOrCreate, [],
    [nop,
        ret(sf('JcImageModifierUtil', 'instance'))]).

    
jmethod('JcImageModifierUtil', i, jm_setColor, [l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor],
    [nop]).

    
jmethod('JcImageModifierUtil', i, jm_changeColor, [l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor],
    [nop]).

    
jmethod('JcImageModifierUtil', i, jm_setAlpha, [l_originalImage, l_image, l_imageIndex, l_alphaInt],
    [nop]).

    
jmethod('JcImageModifierUtil', i, jm_getImageArray, [l_originalImageArray],
    [nop,
        ret(l_originalImageArray)]).

    
jmethod('JcImageModifierUtil', i, jm_handleImage, [l_imageArray, l_index, l_image],
    [nop]).

    
jmethod('JcImageModifierUtil', i, jm_reset, [],
    [nop]).

