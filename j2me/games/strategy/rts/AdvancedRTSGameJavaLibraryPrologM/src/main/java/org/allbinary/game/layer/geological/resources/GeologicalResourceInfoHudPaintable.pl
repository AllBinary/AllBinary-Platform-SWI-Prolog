% Generated Code Do Not Modify

jclass('JcGeologicalResourceInfoHudPaintable', 'JcWaypointInfoHudPaintable', [], [f_keyvalueDrawString_GeologicalResourceInfoHudPaintable = null, f_fontHeight = 0], ['RESOURCES' = null], 'org.allbinary.game.layer.geological.resources', class).

jmethod('JcGeologicalResourceInfoHudPaintable', s, jclinit, [],
    [nop,
        do(scall('JcWaypointInfoHudPaintable', jclinit, [])),
        set(sf('JcGeologicalResourceInfoHudPaintable', 'RESOURCES'), "Resources: ")]).

    
jmethod('JcGeologicalResourceInfoHudPaintable', s, jnew, [],
    [ret(alloc('JcGeologicalResourceInfoHudPaintable', jinit_JcGeologicalResourceInfoHudPaintable, [], false))]).

jmethod('JcGeologicalResourceInfoHudPaintable', i, jinit_JcGeologicalResourceInfoHudPaintable, [],
    [nop,
        do(nv(this, 'JcWaypointInfoHudPaintable', jinit_JcWaypointInfoHudPaintable, [])),
        set(fld(this, f_fontHeight), 0),
        set(fld(this, f_keyvalueDrawString_GeologicalResourceInfoHudPaintable), new('JcKeyValueDrawCharArray', [sf('JcGeologicalResourceInfoHudPaintable', 'RESOURCES'), fld(this, f_textX)]))]).

    
jmethod('JcGeologicalResourceInfoHudPaintable', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcWaypointInfoHudPaintable', jm_updateMeasurement, [l_graphics]))], []),
        do(sup(this, 'JcWaypointInfoHudPaintable', jm_updateMeasurement, [l_graphics])),
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_fontHeight), bin(i, mul, 2, send(l_font, jm_getHeight, [])))]).

    
jmethod('JcGeologicalResourceInfoHudPaintable', i, jm_updateSelectionInfo, [],
    [nop,
        do(sup(this, 'JcWaypointInfoHudPaintable', jm_updateSelectionInfo, [])),
        local(l_rtsLayer, fld(this, f_rtsLayerP)),
        local(l_list, send(fld(l_rtsLayer, f_geographicMapCellPositionAreaBase), jm_getOccupyingGeographicMapCellPositionList, [])),
        local(l_total, 0),
        for([local(l_index, send(l_list, jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            local(l_geographicMapCellPosition, send(l_list, jm_get, [l_index])),
            set(l_total, bin(i, add, l_total, send(send(l_geographicMapCellPosition, jm_getGeologicalResource, []), jm_getTotal, [])))]),
        do(send(fld(this, f_keyvalueDrawString_GeologicalResourceInfoHudPaintable), jm_update, [send(send(this, jm_getPrimitiveLongUtil, []), jm_getCharArray, [l_total]), send(send(this, jm_getPrimitiveLongUtil, []), jm_getCurrentTotalDigits, [])]))]).

    
jmethod('JcGeologicalResourceInfoHudPaintable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcWaypointInfoHudPaintable', jm_paint, [l_graphics]))], []),
        do(sup(this, 'JcWaypointInfoHudPaintable', jm_paint, [l_graphics])),
        do(send(fld(this, f_keyvalueDrawString_GeologicalResourceInfoHudPaintable), jm_paint, [l_graphics, bin(i, add, fld(this, f_y), fld(this, f_fontHeight))]))]).

