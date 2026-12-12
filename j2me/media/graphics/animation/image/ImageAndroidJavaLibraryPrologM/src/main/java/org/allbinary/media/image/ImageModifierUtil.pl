% Generated Code Do Not Modify

jclass('JcImageModifierUtil', 'JObject', [], [f_paint = null], [], 'org.allbinary.media.image', class).

jmethod('JcImageModifierUtil', s, jclinit, [],
    [nop]).

jmethod('JcImageModifierUtil', s, jnew, [],
    [ret(alloc('JcImageModifierUtil', jinit_JcImageModifierUtil, [], false))]).

jmethod('JcImageModifierUtil', i, jinit_JcImageModifierUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_paint), new('JcPaint', [sf('JcPaint', 'ANTI_ALIAS_FLAG')]))]).

    
jmethod('JcImageModifierUtil', s, jm_getInstanceOrCreate, [],
    [nop,
        ret(new('JcImageModifierUtil', []))]).

    
jmethod('JcImageModifierUtil', i, jm_setColor, [l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor],
    [nop,
        do(send(fld(this, f_paint), jm_setColorFilter, [new('JcPorterDuffColorFilter', [send(l_basicColor, jm_intValue, []), fld(sf('JcPorterDuff', 'Mode'), f_SRC_IN)])]))]).

    
jmethod('JcImageModifierUtil', i, jm_changeColor, [l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor],
    [nop,
        do(send(fld(this, f_paint), jm_setColorFilter, [new('JcPorterDuffColorFilter', [send(l_basicColor, jm_intValue, []), fld(sf('JcPorterDuff', 'Mode'), f_SRC_IN)])]))]).

    
jmethod('JcImageModifierUtil', i, jm_setAlpha, [l_originalImage, l_image, l_imageIndex, l_alphaInt],
    [nop,
        if(ne(l_alphaInt, send(fld(this, f_paint), jm_getAlpha, [])), [
            do(send(fld(this, f_paint), jm_setAlpha, [l_alphaInt]))], [])]).

    
jmethod('JcImageModifierUtil', i, jm_getImageArray, [l_originalImageArray],
    [nop,
        ret(l_originalImageArray)]).

    
jmethod('JcImageModifierUtil', i, jm_handleImage, [l_imageArray, l_index, l_image],
    [nop]).

    
jmethod('JcImageModifierUtil', i, jm_reset, [],
    [nop]).

