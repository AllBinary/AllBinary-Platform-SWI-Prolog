% Generated Code Do Not Modify

jclass('JcCustomTextBoxIndexedAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_logUtil = null, f_scaleProperties = null, f_maxLength = 0], [], 'org.allbinary.animation.text', class).

jmethod('JcCustomTextBoxIndexedAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCustomTextBoxIndexedAnimationFactory', s, jnew, [l_fontSize, l_maxLength],
    [ret(alloc('JcCustomTextBoxIndexedAnimationFactory', jinit_JcCustomTextBoxIndexedAnimationFactory, [l_fontSize, l_maxLength], false))]).

jmethod('JcCustomTextBoxIndexedAnimationFactory', i, jinit_JcCustomTextBoxIndexedAnimationFactory, [l_fontSize, l_maxLength],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_scaleProperties), new('JcScaleProperties', [])),
        set(fld(fld(this, f_scaleProperties), f_scaleHeight), l_fontSize),
        set(fld(this, f_maxLength), l_maxLength)]).

    
jmethod('JcCustomTextBoxIndexedAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_abToGBUtil, scall('JcABToGBUtil', jm_getInstance, [])),
        local(l_abCanvas, fld(l_abToGBUtil, f_abCanvas)),
        local(l_font, scall('JcFont', jm_getFont, [sf('JcFont', 'FACE_SYSTEM'), sf('JcFont', 'STYLE_PLAIN'), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        local(l_customTextBox, new('JcCustomTextBox2', [send(l_abCanvas, jm_getCustomCommandListener, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(this, f_maxLength), sf('JcTextField', 'ANY'), l_font, send(send(l_abCanvas, jm_getLayerManager, []), jm_getBackgroundBasicColor, []), send(send(l_abCanvas, jm_getLayerManager, []), jm_getForegroundBasicColor, [])])),
        ret(new('JcCustomTextBoxIndexedAnimation', [l_customTextBox]))]).

    
jmethod('JcCustomTextBoxIndexedAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop,
        local(l_fontSize, fld(fld(this, f_scaleProperties), f_scaleHeight)),
        set(fld(this, f_scaleProperties), l_scaleProperties),
        if(cmp(lt, fld(fld(this, f_scaleProperties), f_scaleHeight), 6), [
            set(fld(fld(this, f_scaleProperties), f_scaleHeight), l_fontSize)], [])]).

