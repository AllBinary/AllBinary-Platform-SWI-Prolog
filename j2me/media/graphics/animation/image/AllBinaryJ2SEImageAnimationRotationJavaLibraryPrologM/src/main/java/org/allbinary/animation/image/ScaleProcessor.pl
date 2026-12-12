% Generated Code Do Not Modify

jclass('JcScaleProcessor', 'JcScaleBaseProcessor', [], [f_logUtil = null, f_commonStrings = null, f_imageScaleUtil = null], ['instanceC' = null], 'org.allbinary.animation.image', class).

jmethod('JcScaleProcessor', s, jclinit, [],
    [nop,
        do(scall('JcScaleBaseProcessor', jclinit, [])),
        set(sf('JcScaleProcessor', 'instanceC'), new('JcScaleProcessor', []))]).

jmethod('JcScaleProcessor', s, jnew, [],
    [ret(alloc('JcScaleProcessor', jinit_JcScaleProcessor, [], false))]).

jmethod('JcScaleProcessor', i, jinit_JcScaleProcessor, [],
    [do(nv(this, 'JcScaleBaseProcessor', jinit_JcScaleBaseProcessor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_imageScaleUtil), scall('JcImageScaleUtil', jm_getInstance, []))]).

    
jmethod('JcScaleProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcScaleProcessor', 'instanceC'))]).

    
jmethod('JcScaleProcessor', i, jm_update, [l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY],
    [nop,
        if(any([and(ne(l_originalImage, null), not(inst(l_originalImage, 'JcImage')))]), [ret(sup(this, 'JcScaleBaseProcessor', jm_update, [l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY]))], []),
        try([
            do(send(fld(this, f_imageScaleUtil), jm_scale2, [l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_UPDATE), l_e]))])], none)]).

