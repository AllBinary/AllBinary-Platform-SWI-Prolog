% Generated Code Do Not Modify

jclass('JcAllBinaryGameLayer', 'JcAllBinaryLayer', ['JcViewPositionEventListenerInterface', 'JcOpenGLSurfaceChangedInterface'], [f_commonStrings = null, f_basicSetColorUtil = null, f_RED = null, f_paintable = null, f_gameKeyEventList = null], [], 'org.allbinary.game.layer', class).

jmethod('JcAllBinaryGameLayer', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayer', jclinit, []))]).

    
jmethod('JcAllBinaryGameLayer', s, jm_createPaintable, [],
    [nop,
        if(sf('JcSWTUtil', 'isSWT'), [
            ret(new('JcSWTBlackPaintable', []))], []),
        ret(scall('JcNullPaintable', jm_getInstance, []))]).

    
jmethod('JcAllBinaryGameLayer', s, jnew, [l_name, l_layerInfo, l_viewPosition],
    [ret(alloc('JcAllBinaryGameLayer', jinit_JcAllBinaryGameLayer, [l_name, l_layerInfo, l_viewPosition], false))]).

jmethod('JcAllBinaryGameLayer', i, jinit_JcAllBinaryGameLayer, [l_name, l_layerInfo, l_viewPosition],
    [nop,
        do(nv(this, 'JcAllBinaryLayer', jinit_JcAllBinaryLayer, [l_name, l_layerInfo, l_viewPosition])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_basicSetColorUtil), scall('JcBasicColorSetUtil', jm_getInstance, [])),
        set(fld(this, f_RED), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED)),
        set(fld(this, f_paintable), scall('JcAllBinaryGameLayer', jm_createPaintable, [])),
        set(fld(this, f_gameKeyEventList), new('JcBasicArrayListD', []))]).

    
jmethod('JcAllBinaryGameLayer', i, jm_set, [l_gl],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcAllBinaryGameLayer', i, jm_move, [],
    [nop]).

    
jmethod('JcAllBinaryGameLayer', i, jm_getGameKeyEventList, [],
    [nop,
        ret(fld(this, f_gameKeyEventList))]).

    
jmethod('JcAllBinaryGameLayer', i, jm_processInput, [l_allBinaryLayerManager],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcAllBinaryGameLayer', i, jm_processTick, [l_allBinaryLayerManager],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcAllBinaryGameLayer', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcAllBinaryGameLayer', i, jm_onViewPositionChangeEvent, [],
    [nop,
        do(send(this, jm_onChangeEvent, [fld(this, f_viewPositionEvent)]))]).

    
jmethod('JcAllBinaryGameLayer', i, jm_onChangeEvent, [l_layerManagerEvent],
    [nop,
        if(any([and(ne(l_layerManagerEvent, null), not(inst(l_layerManagerEvent, 'JcViewPositionEvent')))]), [ret(sup(this, 'JcAllBinaryLayer', jm_onChangeEvent, [l_layerManagerEvent]))], []),
        if(scall('JcGameLayerUtil', jm_isOnScreen, [this]), [
            do(send(this, jm_setVisible, [true]))], [
            do(send(this, jm_setVisible, [false]))])]).

    
jmethod('JcAllBinaryGameLayer', i, jm_paintFirst, [l_graphics],
    [nop,
        do(send(fld(this, f_paintable), jm_paint, [l_graphics]))]).

    
jmethod('JcAllBinaryGameLayer', i, jm_paintDebug, [l_graphics],
    [nop,
        local(l_viewPosition, send(this, jm_getViewPosition, [])),
        local(l_viewX, send(l_viewPosition, jm_getX, [])),
        local(l_viewY, send(l_viewPosition, jm_getY, [])),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, fld(this, f_RED)])),
        do(send(l_graphics, jm_drawRect, [l_viewX, l_viewY, send(this, jm_getWidth, []), send(this, jm_getHeight, [])]))]).

    
jmethod('JcAllBinaryGameLayer', i, jm_setWidth, [l_width],
    [nop,
        do(sup(this, 'JcAllBinaryLayer', jm_setLayerWidth, [l_width])),
        do(send(this, jm_setHalfWidth, [bin(i, shr, l_width, 1)]))]).

    
jmethod('JcAllBinaryGameLayer', i, jm_setHeight, [l_height],
    [nop,
        do(sup(this, 'JcAllBinaryLayer', jm_setLayerHeight, [l_height])),
        do(send(this, jm_setHalfHeight, [bin(i, shr, l_height, 1)]))]).

