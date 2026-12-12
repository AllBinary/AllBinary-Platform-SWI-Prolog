% Generated Code Do Not Modify

jclass('JcMyFormUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_popupMenuRectangle = null], ['instance' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcMyFormUtil', s, jclinit, [],
    [nop,
        set(sf('JcMyFormUtil', 'instance'), new('JcMyFormUtil', []))]).

jmethod('JcMyFormUtil', s, jnew, [],
    [ret(alloc('JcMyFormUtil', jinit_JcMyFormUtil, [], false))]).

jmethod('JcMyFormUtil', i, jinit_JcMyFormUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_popupMenuRectangle), sf('JcRectangleFactory', 'SINGLETON'))]).

    
jmethod('JcMyFormUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMyFormUtil', 'instance'))]).

    
jmethod('JcMyFormUtil', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_isOpenGL, send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)])),
        local(l_TOTAL_CHAR_WIDTH, cond(and(send(scall('JcSWTJOGLProcessor', jm_getInstance, []), jm_isJOGL, []), l_isOpenGL), 2, 3)),
        local(l_width, scall('JcMyFontProcessor', jm_defaultStringWidth, [l_font, l_TOTAL_CHAR_WIDTH])),
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        if(cmp(lt, send(l_displayInfo, jm_getLastHeight, []), 320), [
            set(fld(this, f_popupMenuRectangle), new('JcRectangle', [send(l_pointFactory, jm_createXY, [0, 25]), l_width, bin(i, add, bin(i, mul, send(l_font, jm_getHeight, []), 4), 2)]))], [
            set(fld(this, f_popupMenuRectangle), new('JcRectangle', [send(l_pointFactory, jm_createXY, [0, bin(i, sub, send(l_displayInfo, jm_getLastHalfHeight, []), 70)]), l_width, bin(i, mul, send(l_font, jm_getHeight, []), 5)]))])]).

    
jmethod('JcMyFormUtil', i, jm_getPopupMenuRectangle, [],
    [nop,
        ret(fld(this, f_popupMenuRectangle))]).

