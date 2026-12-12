% Generated Code Do Not Modify

jclass('JcAllBinaryLayer', 'JcLayer', ['JcLayerInterface'], [f_viewPositionEvent = null, f_halfWidth = 0, f_halfHeight = 0, f_name = null, f_viewPosition = null], ['NULL_ALLBINARY_LAYER' = null, 'TYPE' = null], 'org.allbinary.layer', class).

jmethod('JcAllBinaryLayer', s, jclinit, [],
    [nop,
        do(scall('JcLayer', jclinit, [])),
        set(sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER'), new('JcAllBinaryLayer', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcRectangleFactory', 'SINGLETON'), sf('JcViewPositionBase', 'NULL_VIEW_POSITION')])),
        set(sf('JcAllBinaryLayer', 'TYPE'), "Type: ")]).

    
jmethod('JcAllBinaryLayer', s, jnew, [l_name, l_rectangle, l_viewPosition],
    [ret(alloc('JcAllBinaryLayer', jinit_JcAllBinaryLayer, [l_name, l_rectangle, l_viewPosition], false))]).

jmethod('JcAllBinaryLayer', i, jinit_JcAllBinaryLayer, [l_name, l_rectangle, l_viewPosition],
    [nop,
        do(nv(this, 'JcLayer', jinit_JcLayer, [send(l_rectangle, jm_getWidth, []), send(l_rectangle, jm_getHeight, [])])),
        set(fld(this, f_viewPositionEvent), new('JcViewPositionEvent', [this])),
        set(fld(this, f_viewPosition), sf('JcViewPositionBase', 'NULL_VIEW_POSITION')),
        local(l_localName, null),
        set(l_localName, send(send(send(send(new('JcStringMaker', []), jm_append, [l_name]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON)]), jm_append, [scall('JcInteger', jm_toHexString, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this])])]), jm_toString, [])),
        set(fld(this, f_name), l_localName),
        local(l_point, send(l_rectangle, jm_getPoint, [])),
        do(send(this, jm_setPosition, [send(l_point, jm_getX, []), send(l_point, jm_getY, []), send(l_point, jm_getZ, [])])),
        do(send(this, jm_setHalfWidth, [bin(i, shr, send(this, jm_getWidth, []), 1)])),
        do(send(this, jm_setHalfHeight, [bin(i, shr, send(this, jm_getHeight, []), 1)])),
        set(fld(this, f_viewPosition), l_viewPosition),
        do(send(fld(this, f_viewPosition), jm_setAllbinaryLayer, [this]))]).

    
jmethod('JcAllBinaryLayer', i, jm_setPosition, [l_x, l_y, l_z],
    [nop,
        do(sup(this, 'JcLayer', jm_setPosition, [l_x, l_y, l_z]))]).

    
jmethod('JcAllBinaryLayer', i, jm_moveDXYZ, [l_dx, l_dy, l_dz],
    [nop,
        do(sup(this, 'JcLayer', jm_moveDXYZ, [l_dx, l_dy, l_dz]))]).

    
jmethod('JcAllBinaryLayer', i, jm_getXP, [],
    [nop,
        ret(sup(this, 'JcLayer', jm_getXP, []))]).

    
jmethod('JcAllBinaryLayer', i, jm_getYP, [],
    [nop,
        ret(sup(this, 'JcLayer', jm_getYP, []))]).

    
jmethod('JcAllBinaryLayer', i, jm_getZP, [],
    [nop,
        ret(sup(this, 'JcLayer', jm_getZP, []))]).

    
jmethod('JcAllBinaryLayer', i, jm_getWidth, [],
    [nop,
        ret(sup(this, 'JcLayer', jm_getWidth, []))]).

    
jmethod('JcAllBinaryLayer', i, jm_getHeight, [],
    [nop,
        ret(sup(this, 'JcLayer', jm_getHeight, []))]).

    
jmethod('JcAllBinaryLayer', i, jm_setVisible, [l_visible],
    [nop,
        do(sup(this, 'JcLayer', jm_setVisible, [l_visible]))]).

    
jmethod('JcAllBinaryLayer', i, jm_isVisible, [],
    [nop,
        ret(sup(this, 'JcLayer', jm_isVisible, []))]).

    
jmethod('JcAllBinaryLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcLayer', jm_paint, [l_graphics]))], []),
        do(sup(this, 'JcLayer', jm_paint, [l_graphics]))]).

    
jmethod('JcAllBinaryLayer', i, jm_onChangeEvent, [l_layerManagerEvent],
    [nop]).

    
jmethod('JcAllBinaryLayer', i, jm_paintThreed, [l_graphics],
    [nop]).

    
jmethod('JcAllBinaryLayer', i, jm_getX2, [],
    [nop,
        ret(bin(i, add, send(this, jm_getXP, []), send(this, jm_getWidth, [])))]).

    
jmethod('JcAllBinaryLayer', i, jm_getY2, [],
    [nop,
        ret(bin(i, add, send(this, jm_getYP, []), send(this, jm_getHeight, [])))]).

    
jmethod('JcAllBinaryLayer', i, jm_getZ2, [],
    [nop,
        ret(conv(i, bin(l, add, conv(l, send(this, jm_getZP, [])), send(this, jm_getDepth, []))))]).

    
jmethod('JcAllBinaryLayer', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcAllBinaryLayer', i, jm_setHalfWidth, [l_halfWidth],
    [nop,
        set(fld(this, f_halfWidth), l_halfWidth)]).

    
jmethod('JcAllBinaryLayer', i, jm_getHalfWidth, [],
    [nop,
        ret(fld(this, f_halfWidth))]).

    
jmethod('JcAllBinaryLayer', i, jm_setHalfHeight, [l_halfHeight],
    [nop,
        set(fld(this, f_halfHeight), l_halfHeight)]).

    
jmethod('JcAllBinaryLayer', i, jm_getHalfHeight, [],
    [nop,
        ret(fld(this, f_halfHeight))]).

    
jmethod('JcAllBinaryLayer', i, jm_getHalfDepth, [],
    [nop,
        ret(bin(i, div, conv(i, send(this, jm_getDepth, [])), 2))]).

    
jmethod('JcAllBinaryLayer', i, jm_getViewPosition, [],
    [nop,
        ret(fld(this, f_viewPosition))]).

    
jmethod('JcAllBinaryLayer', i, jm_setViewPosition, [l_viewPosition],
    [nop,
        set(fld(this, f_viewPosition), l_viewPosition)]).

    
jmethod('JcAllBinaryLayer', i, jm_getGroupInterface, [],
    [nop,
        ret(fld(scall('JcBasicGroupFactory', jm_getInstance, []), f_NONE_ARRAY))]).

    
jmethod('JcAllBinaryLayer', i, jm_implmentsTickableInterface, [],
    [nop,
        ret(false)]).

    
jmethod('JcAllBinaryLayer', i, jm_implmentsGameInputInterface, [],
    [nop,
        ret(false)]).

    
jmethod('JcAllBinaryLayer', i, jm_implmentsArtificialIntelligenceCompositeInterface, [],
    [nop,
        ret(false)]).

    
jmethod('JcAllBinaryLayer', i, jm_implmentsCollidableInterface, [],
    [nop,
        ret(false)]).

    
jmethod('JcAllBinaryLayer', i, jm_implementsThreedInterface, [],
    [nop,
        ret(send(scall('JcOpenGLFeatureUtil', jm_getInstance, []), jm_isAnyThreed, []))]).

    
jmethod('JcAllBinaryLayer', i, jm_getType, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcAllBinaryLayer', i, jm_getMultiPlayerType, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcAllBinaryLayer', i, jm_toStringAppend, [l_stringBuffer],
    [nop,
        if(any([and(ne(l_stringBuffer, null), not(inst(l_stringBuffer, 'JcStringMaker')))]), [ret(sup(this, 'JcLayer', jm_toStringAppend, [l_stringBuffer]))], []),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_positionStrings, scall('JcPositionStrings', jm_getInstance, [])),
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COLON)])),
        do(send(l_stringBuffer, jm_append, [sf('JcAllBinaryLayer', 'TYPE')])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getType, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_X_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getXP, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Y_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getYP, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_positionStrings, f_Z_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getZP, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_WIDTH_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getWidth, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_HEIGHT_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getHeight, [])]))]).

    
jmethod('JcAllBinaryLayer', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(this, jm_toStringAppend, [l_stringBuffer])),
        ret(send(l_stringBuffer, jm_toString, []))]).

