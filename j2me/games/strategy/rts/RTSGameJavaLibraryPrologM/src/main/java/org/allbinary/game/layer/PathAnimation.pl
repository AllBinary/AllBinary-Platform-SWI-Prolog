% Generated Code Do Not Modify

jclass('JcPathAnimation', 'JcAnimation', [], [f_logUtil = null, f_linePathAnimation = null, f_pathFindingLayer = null, f_allBinaryGameLayerManagerP = null, f_startColor = null, f_middleColor = null, f_endColor = null], [], 'org.allbinary.game.layer', class).

jmethod('JcPathAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, []))]).

    
jmethod('JcPathAnimation', s, jnew, [l_pathFindingLayer, l_linePathAnimation],
    [ret(alloc('JcPathAnimation', jinit_JcPathAnimation, [l_pathFindingLayer, l_linePathAnimation], false))]).

jmethod('JcPathAnimation', i, jinit_JcPathAnimation, [l_pathFindingLayer, l_linePathAnimation],
    [nop,
        do(nv(this, 'JcAnimation', jinit_JcAnimation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_allBinaryGameLayerManagerP), scall('JcAllBinaryGameLayerManager', jm_getNullInstance, [])),
        set(fld(this, f_startColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED)),
        set(fld(this, f_middleColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLUE)),
        set(fld(this, f_endColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_GREEN)),
        set(fld(this, f_pathFindingLayer), l_pathFindingLayer),
        set(fld(this, f_linePathAnimation), l_linePathAnimation)]).

    
jmethod('JcPathAnimation', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        set(fld(this, f_allBinaryGameLayerManagerP), l_allBinaryGameLayerManager)]).

    
jmethod('JcPathAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcPathAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        try([
            local(l_waypointBehaviorBase, send(fld(this, f_pathFindingLayer), jm_getWaypointBehavior, [])),
            if(ne(l_waypointBehaviorBase, null), [
                local(l_geographicMapCellHistory, send(l_waypointBehaviorBase, jm_getCurrentGeographicMapCellHistory, [])),
                local(l_list, send(l_geographicMapCellHistory, jm_getTracked, [])),
                local(l_size, send(l_list, jm_size, [])),
                if(cmp(gt, l_size, 0), [
                    local(l_geographicMapCompositeInterface, fld(this, f_allBinaryGameLayerManagerP)),
                    local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
                    local(l_tiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
                    local(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
                    local(l_nextPoint, null),
                    local(l_point, null),
                    local(l_start, bin(i, sub, l_size, 2)),
                    for([local(l_index, 0)], cmp(lt, l_index, bin(i, sub, l_size, 1)), [do(pre(l_index, i, 1))], [
                        if(eq(l_index, l_start), [
                            do(send(this, jm_setBasicColorP, [fld(this, f_startColor)])),
                            do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])]))], [
                            if(send(l_geographicMapCellHistory, jm_isVisited, [l_geographicMapCellPosition]), [
                            do(send(this, jm_setBasicColorP, [fld(this, f_endColor)])),
                            do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])]))], [
                            do(send(this, jm_setBasicColorP, [fld(this, f_middleColor)])),
                            do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])]))])]),
                        set(l_geographicMapCellPosition, send(l_list, jm_get, [l_index])),
                        set(l_point, send(l_geographicMapCellPosition, jm_getMidPoint, [])),
                        set(l_geographicMapCellPosition, send(l_list, jm_get, [bin(i, add, l_index, 1)])),
                        set(l_nextPoint, send(l_geographicMapCellPosition, jm_getMidPoint, [])),
                        do(send(fld(this, f_linePathAnimation), jm_paint, [l_graphics, l_point, l_nextPoint, l_tiledLayer]))])], [])], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_putF, ["Cleared Target", this, fld(scall('JcCanvasStrings', jm_getInstance, []), f_PAINT)]))])], none)]).

