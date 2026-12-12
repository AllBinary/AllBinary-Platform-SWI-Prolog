% Generated Code Do Not Modify

jclass('JcBasicPopupMenuPaintable', 'JcPaintable', ['JcUpdateMyFontInterface'], [f_basicSetColorUtil = null, f_drawStringUtil = null, f_label = null, f_foregroundBasicColor = null, f_myFontProcessor = null, f_rectangle = null, f_BORDER = 0, f_heightOffset = 0, f_offset = 0, f_animationInterface = null], ['NAME' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcBasicPopupMenuPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, [])),
        set(sf('JcBasicPopupMenuPaintable', 'NAME'), "MENU")]).

    
jmethod('JcBasicPopupMenuPaintable', s, jnew, [l_rectangle, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcBasicPopupMenuPaintable', jinit_JcBasicPopupMenuPaintable, [l_rectangle, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcBasicPopupMenuPaintable', i, jinit_JcBasicPopupMenuPaintable, [l_rectangle, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_basicSetColorUtil), scall('JcBasicColorSetUtil', jm_getInstance, [])),
        set(fld(this, f_drawStringUtil), scall('JcDrawVerticalStringUtil', jm_getInstance, [])),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_foregroundBasicColor), l_foregroundBasicColor),
        set(fld(this, f_label), sf('JcBasicPopupMenuPaintable', 'NAME')),
        set(fld(this, f_rectangle), l_rectangle),
        if(or(scall('JcJ2MEUtil', jm_isJ2ME, []), scall('JcJ2MEUtil', jm_isHTML, [])), [
            set(fld(this, f_animationInterface), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]))], [
            set(fld(this, f_animationInterface), new('JcRectangleFilledAnimation', [send(fld(this, f_rectangle), jm_getWidth, []), send(fld(this, f_rectangle), jm_getHeight, []), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_TRANSPARENT_GREY)]))]),
        do(send(this, jm_init, [l_rectangle]))]).

    
jmethod('JcBasicPopupMenuPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_isOpenGL, send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)])),
        do(send(fld(this, f_drawStringUtil), jm_updateMeasurement, [l_graphics, fld(this, f_label)])),
        local(l_BORDER, 0),
        if(or(scall('JcJ2MEUtil', jm_isHTML, []), l_isOpenGL), [
            set(l_BORDER, bin(i, div, scall('JcMyFontProcessor', jm_defaultCharWidth, [l_font]), 2))], [
            if(or(or(scall('JcAndroidUtil', jm_isAndroid, []), scall('JcJ2MEUtil', jm_isJ2SE, [])), sf('JcSWTUtil', 'isSWT')), [
            set(l_BORDER, scall('JcMyFontProcessor', jm_defaultCharWidth, [l_font]))], [
            set(l_BORDER, bin(i, mul, scall('JcMyFontProcessor', jm_defaultCharWidth, [l_font]), 2))])]),
        set(fld(this, f_BORDER), l_BORDER),
        set(fld(this, f_heightOffset), bin(i, sub, send(fld(this, f_rectangle), jm_getHeight, []), bin(i, mul, send(l_font, jm_getHeight, []), send(sf('JcBasicPopupMenuPaintable', 'NAME'), jm_length, [])))),
        if(send(scall('JcOpenGLFeatureUtil', jm_getInstance, []), jm_isAnyThreed, []), [
            set(fld(this, f_heightOffset), bin(i, sub, fld(this, f_heightOffset), bin(i, add, send(l_font, jm_getHeight, []), 2))),
            if(scall('JcAndroidUtil', jm_isAndroid, []), [
                set(fld(this, f_heightOffset), send(l_font, jm_getHeight, []))], [
                set(fld(this, f_heightOffset), bin(i, sub, fld(this, f_heightOffset), bin(i, add, send(l_font, jm_getHeight, []), 2)))])], []),
        set(fld(this, f_offset), bin(i, add, bin(i, shr, fld(this, f_heightOffset), 1), cond(send(scall('JcSWTJOGLProcessor', jm_getInstance, []), jm_isJOGL, []), 4, 0))),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcBasicPopupMenuPaintable', i, jm_init, [l_rectangle],
    [nop,
        set(fld(this, f_rectangle), l_rectangle),
        local(l_width, send(fld(this, f_rectangle), jm_getWidth, [])),
        local(l_height, send(fld(this, f_rectangle), jm_getHeight, [])),
        if(or(scall('JcJ2MEUtil', jm_isJ2ME, []), scall('JcJ2MEUtil', jm_isHTML, [])), [], [
            local(l_rectangleFilledAnimation, fld(this, f_animationInterface)),
            do(send(l_rectangleFilledAnimation, jm_setWidth, [l_width])),
            do(send(l_rectangleFilledAnimation, jm_setHeight, [l_height]))])]).

    
jmethod('JcBasicPopupMenuPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_point, send(fld(this, f_rectangle), jm_getPoint, [])),
        local(l_x, send(l_point, jm_getX, [])),
        local(l_y, send(l_point, jm_getY, [])),
        local(l_width, send(fld(this, f_rectangle), jm_getWidth, [])),
        local(l_height, send(fld(this, f_rectangle), jm_getHeight, [])),
        do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, l_x, l_y])),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, fld(this, f_foregroundBasicColor)])),
        do(send(fld(this, f_drawStringUtil), jm_paintVerticle, [l_graphics, fld(this, f_label), bin(i, add, l_x, fld(this, f_BORDER)), bin(i, add, l_y, fld(this, f_offset)), 0])),
        do(send(l_graphics, jm_drawRect, [l_x, l_y, l_width, l_height]))]).

