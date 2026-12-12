% Generated Code Do Not Modify

jclass('JcHealthBarThreedAnimation', 'JcHealthBarAnimation', [], [f_rectangle = null, f_basicColorFactory_HealthBarThreedAnimation = null, f_object3dProcessor = null], [], 'org.allbinary.game.health', class).

jmethod('JcHealthBarThreedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcHealthBarAnimation', jclinit, []))]).

    
jmethod('JcHealthBarThreedAnimation', s, jnew, [l_layerInterface, l_location],
    [ret(alloc('JcHealthBarThreedAnimation', jinit_JcHealthBarThreedAnimation, [l_layerInterface, l_location], false))]).

jmethod('JcHealthBarThreedAnimation', i, jinit_JcHealthBarThreedAnimation, [l_layerInterface, l_location],
    [nop,
        do(nv(this, 'JcHealthBarAnimation', jinit_JcHealthBarAnimation, [l_layerInterface, l_location])),
        set(fld(this, f_basicColorFactory_HealthBarThreedAnimation), scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_object3dProcessor), send(scall('JcObject3dProcessorUtil', jm_getInstance, []), jm_getInstanceObject3dProcessor, [])),
        set(fld(this, f_basicColor), fld(fld(this, f_basicColorFactory_HealthBarThreedAnimation), f_GREEN)),
        set(fld(this, f_colorP), send(fld(this, f_basicColor), jm_intValue, [])),
        set(fld(this, f_rectangle), new('JcRectangle', [0, 0, 1, 1, fld(this, f_basicColor)])),
        do(send(fld(this, f_rectangle), jm_setDoubleSidedEnabled, [true])),
        do(send(fld(this, f_rectangle), jm_setNormalsEnabled, [false])),
        do(send(fld(this, f_rectangle), jm_setTexturesEnabled, [false]))]).

    
jmethod('JcHealthBarThreedAnimation', i, jm_updateColor, [],
    [nop,
        local(l_colorBufferList, send(send(fld(this, f_rectangle), jm_getVertices, []), jm_getColor4BufferList, [])),
        local(l_size, send(l_colorBufferList, jm_size, [])),
        for([local(l_index, l_size)], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(l_colorBufferList, jm_set, [l_index, fld(this, f_basicColor)]))])]).

    
jmethod('JcHealthBarThreedAnimation', i, jm_updateSize, [],
    [nop,
        local(l_number3dBufferList, send(send(fld(this, f_rectangle), jm_getVertices, []), jm_getPointsOnFacesNumber3dBufferList, [])),
        local(l_width, fld(this, f_x2)),
        local(l_height, bin(i, mul, fld(this, f_thickness), 2)),
        local(l_segsH, 1),
        local(l_segsW, 1),
        local(l_row, 0),
        local(l_col, 0),
        local(l_w, conv(d, bin(i, div, l_width, l_segsW))),
        local(l_h, conv(d, bin(i, div, l_height, l_segsH))),
        local(l_width5, bin(d, div, conv(d, l_width), 2.0)),
        local(l_height5, bin(d, div, conv(d, l_height), 2.0)),
        local(l_index, 0),
        for([set(l_row, 0)], cmp(le, l_row, l_segsH), [do(pre(l_row, i, 1))], [
            for([set(l_col, 0)], cmp(le, l_col, l_segsW), [do(pre(l_col, i, 1))], [
                do(send(l_number3dBufferList, jm_set, [post(l_index, i, 1), bin(d, sub, bin(d, mul, conv(d, l_col), l_w), l_width5), bin(d, sub, bin(d, mul, conv(d, l_row), l_h), l_height5), 0.0]))])])]).

    
jmethod('JcHealthBarThreedAnimation', i, jm_onHealthChange, [l_newX2],
    [nop,
        do(sup(this, 'JcHealthBarAnimation', jm_onHealthChange, [l_newX2])),
        do(send(this, jm_updateColor, [])),
        do(send(this, jm_updateSize, []))]).

    
jmethod('JcHealthBarThreedAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop,
        local(l_openGLESGraphics, l_graphics),
        local(l_gl, send(l_openGLESGraphics, jm_getGl10, [])),
        local(l_viewPosition, send(fld(this, f_allbinaryLayer), jm_getViewPosition, [])),
        local(l_positionNumber3d, send(fld(this, f_rectangle), jm_getPosition, [])),
        set(fld(l_positionNumber3d, f_x), neg(d, conv(d, send(l_viewPosition, jm_getX, [])))),
        set(fld(l_positionNumber3d, f_z), neg(d, conv(d, send(l_viewPosition, jm_getY, [])))),
        set(fld(l_positionNumber3d, f_y), conv(d, bin(i, add, send(l_viewPosition, jm_getZ, []), send(fld(this, f_allbinaryLayer), jm_getHeight, [])))),
        do(send(fld(this, f_object3dProcessor), jm_drawObject, [l_gl, fld(this, f_rectangle)]))]).

