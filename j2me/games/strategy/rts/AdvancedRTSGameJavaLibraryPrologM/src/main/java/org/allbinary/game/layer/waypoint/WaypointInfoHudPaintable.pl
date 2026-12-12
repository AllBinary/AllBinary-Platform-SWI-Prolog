% Generated Code Do Not Modify

jclass('JcWaypointInfoHudPaintable', 'JcSelectionHudPaintable', [], [f_keyvalueDrawString = null, f_rtsLayerP = null, f_textLine2Y = 0], [], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcWaypointInfoHudPaintable', s, jclinit, [],
    [nop,
        do(scall('JcSelectionHudPaintable', jclinit, []))]).

    
jmethod('JcWaypointInfoHudPaintable', s, jnew, [],
    [ret(alloc('JcWaypointInfoHudPaintable', jinit_JcWaypointInfoHudPaintable, [], false))]).

jmethod('JcWaypointInfoHudPaintable', i, jinit_JcWaypointInfoHudPaintable, [],
    [nop,
        do(nv(this, 'JcSelectionHudPaintable', jinit_JcSelectionHudPaintable, [])),
        set(fld(this, f_rtsLayerP), sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')),
        set(fld(this, f_keyvalueDrawString), new('JcKeyValueDrawString', ["Owner: ", fld(this, f_textX)]))]).

    
jmethod('JcWaypointInfoHudPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcSelectionHudPaintable', jm_updateMeasurement, [l_graphics]))], []),
        do(sup(this, 'JcSelectionHudPaintable', jm_updateMeasurement, [l_graphics])),
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_textLine2Y), bin(i, add, fld(this, f_y), send(l_font, jm_getHeight, [])))]).

    
jmethod('JcWaypointInfoHudPaintable', i, jm_updateSelectionInfo, [],
    [nop,
        local(l_rtsLayer, fld(this, f_rtsLayerP)),
        do(send(this, jm_setName, [send(l_rtsLayer, jm_getName, [])])),
        do(send(this, jm_setAnimationInterface, [send(l_rtsLayer, jm_getVerticleBuildAnimationInterface, [])])),
        do(send(fld(this, f_keyvalueDrawString), jm_update, [send(send(l_rtsLayer, jm_getParentLayer, []), jm_getName, [])]))]).

    
jmethod('JcWaypointInfoHudPaintable', i, jm_setRtsLayer, [l_rtsLayer],
    [nop,
        set(fld(this, f_rtsLayerP), l_rtsLayer)]).

    
jmethod('JcWaypointInfoHudPaintable', i, jm_getRtsLayer, [],
    [nop,
        ret(fld(this, f_rtsLayerP))]).

    
jmethod('JcWaypointInfoHudPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcSelectionHudPaintable', jm_paint, [l_graphics]))], []),
        do(sup(this, 'JcSelectionHudPaintable', jm_paint, [l_graphics])),
        do(send(fld(this, f_keyvalueDrawString), jm_paint, [l_graphics, fld(this, f_textLine2Y)])),
        do(send(send(this, jm_getAnimationInterface, []), jm_paintXY, [l_graphics, fld(this, f_imageX), fld(this, f_y)]))]).

