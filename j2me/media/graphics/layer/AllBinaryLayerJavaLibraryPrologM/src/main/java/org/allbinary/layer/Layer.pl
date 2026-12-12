% Generated Code Do Not Modify

jclass('JcLayer', 'JObject', [], [f_logUtil = null, f_x = 0, f_y = 0, f_z = 0, f_width = 0, f_height = 0, f_visible = false], ['ID' = null], 'org.allbinary.layer', class).

jmethod('JcLayer', s, jclinit, [],
    [nop,
        set(sf('JcLayer', 'ID'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0]))]).

    
jmethod('JcLayer', s, jnew, [l_width, l_height],
    [ret(alloc('JcLayer', jinit_JcLayer, [l_width, l_height], false))]).

jmethod('JcLayer', i, jinit_JcLayer, [l_width, l_height],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_z), 3),
        set(fld(this, f_visible), true),
        do(send(this, jm_setLayerWidth, [l_width])),
        do(send(this, jm_setLayerHeight, [l_height]))]).

    
jmethod('JcLayer', i, jm_setPosition, [l_x, l_y, l_z],
    [nop,
        set(fld(this, f_x), l_x),
        set(fld(this, f_y), l_y),
        set(fld(this, f_z), l_z)]).

    
jmethod('JcLayer', i, jm_moveDXY, [l_dx, l_dy],
    [nop,
        set(fld(this, f_x), bin(i, add, fld(this, f_x), l_dx)),
        set(fld(this, f_y), bin(i, add, fld(this, f_y), l_dy))]).

    
jmethod('JcLayer', i, jm_moveDXYZ, [l_dx, l_dy, l_dz],
    [nop,
        set(fld(this, f_x), bin(i, add, fld(this, f_x), l_dx)),
        set(fld(this, f_y), bin(i, add, fld(this, f_y), l_dy)),
        set(fld(this, f_z), bin(i, add, fld(this, f_z), l_dz))]).

    
jmethod('JcLayer', i, jm_getXP, [],
    [nop,
        ret(fld(this, f_x))]).

    
jmethod('JcLayer', i, jm_getYP, [],
    [nop,
        ret(fld(this, f_y))]).

    
jmethod('JcLayer', i, jm_getZP, [],
    [nop,
        ret(fld(this, f_z))]).

    
jmethod('JcLayer', i, jm_getWidth, [],
    [nop,
        ret(fld(this, f_width))]).

    
jmethod('JcLayer', i, jm_getHeight, [],
    [nop,
        ret(fld(this, f_height))]).

    
jmethod('JcLayer', i, jm_getDepth, [],
    [nop,
        ret(0)]).

    
jmethod('JcLayer', i, jm_setVisible, [l_visible],
    [nop,
        set(fld(this, f_visible), l_visible)]).

    
jmethod('JcLayer', i, jm_isVisible, [],
    [nop,
        ret(fld(this, f_visible))]).

    
jmethod('JcLayer', i, jm_paint, [l_graphics],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_canvasStrings, scall('JcCanvasStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_NOT_IMPLEMENTED), this, fld(l_canvasStrings, f_PAINT)]))]).

    
jmethod('JcLayer', i, jm_setLayerWidth, [l_width],
    [nop,
        if(cmp(lt, l_width, 0), [
            throw(new('JcIllegalArgumentException', []))], []),
        set(fld(this, f_width), l_width)]).

    
jmethod('JcLayer', i, jm_setLayerHeight, [l_height],
    [nop,
        if(cmp(lt, l_height, 0), [
            throw(new('JcIllegalArgumentException', []))], []),
        set(fld(this, f_height), l_height)]).

    
jmethod('JcLayer', i, jm_toStringAppend, [l_stringBuffer],
    [nop]).

