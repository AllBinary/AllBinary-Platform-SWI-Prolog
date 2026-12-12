% Generated Code Do Not Modify

jclass('JcCustomTextAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_logUtil = null, f_animationBehaviorFactory = null, f_basicColor = null, f_text = null, f_initScaleHeight = 0, f_dx = 0, f_dy = 0, f_font = null, f_scaleProperties = null], [], 'org.allbinary.animation.text', class).

jmethod('JcCustomTextAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCustomTextAnimationFactory', s, jm_createDXY, [l_text, l_fontSize, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        local(l_customTextAnimationFactory, new('JcCustomTextAnimationFactory', [l_text, l_fontSize, l_animationBehaviorFactory])),
        set(fld(l_customTextAnimationFactory, f_dx), l_dx),
        set(fld(l_customTextAnimationFactory, f_dy), l_dy),
        ret(l_customTextAnimationFactory)]).

    
jmethod('JcCustomTextAnimationFactory', s, jnew, [l_text, l_fontSize, l_animationBehaviorFactory],
    [ret(alloc('JcCustomTextAnimationFactory', jinit_JcCustomTextAnimationFactory, [l_text, l_fontSize, l_animationBehaviorFactory], false))]).

jmethod('JcCustomTextAnimationFactory', i, jinit_JcCustomTextAnimationFactory, [l_text, l_fontSize, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK)),
        set(fld(this, f_dx), 0),
        set(fld(this, f_dy), 0),
        set(fld(this, f_scaleProperties), new('JcScaleProperties', [])),
        set(fld(this, f_text), l_text),
        set(fld(fld(this, f_scaleProperties), f_scaleHeight), bin(i, sub, l_fontSize, bin(i, div, l_fontSize, 4))),
        set(fld(this, f_initScaleHeight), fld(fld(this, f_scaleProperties), f_scaleHeight)),
        set(fld(this, f_animationBehaviorFactory), l_animationBehaviorFactory),
        set(fld(this, f_font), scall('JcFont', jm_getFont, [sf('JcFont', 'FACE_SYSTEM'), sf('JcFont', 'STYLE_PLAIN'), fld(this, f_initScaleHeight)]))]).

    
jmethod('JcCustomTextAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_customTextAnimation, null),
        if(or(ne(fld(this, f_dx), 0), ne(fld(this, f_dy), 0)), [
            set(l_customTextAnimation, new('JcAdjustCustomTextAnimation', [fld(this, f_text), fld(fld(this, f_scaleProperties), f_scaleHeight), fld(this, f_dx), fld(this, f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            set(l_customTextAnimation, new('JcCustomTextAnimation', [fld(this, f_text), fld(fld(this, f_scaleProperties), f_scaleHeight), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]),
        do(send(l_customTextAnimation, jm_setBasicColorP, [fld(this, f_basicColor)])),
        ret(l_customTextAnimation)]).

    
jmethod('JcCustomTextAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

    
jmethod('JcCustomTextAnimationFactory', i, jm_getWidth, [],
    [nop,
        ret(send(fld(this, f_font), jm_stringWidth, [fld(this, f_text)]))]).

    
jmethod('JcCustomTextAnimationFactory', i, jm_getHeight, [],
    [nop,
        ret(send(fld(this, f_font), jm_getHeight, []))]).

