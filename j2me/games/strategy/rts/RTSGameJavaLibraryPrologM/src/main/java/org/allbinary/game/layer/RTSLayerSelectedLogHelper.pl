% Generated Code Do Not Modify

jclass('JcRTSLayerSelectedLogHelper', 'JcRTSLayerLogHelper', [], [f_logUtil = null, f_commonSeps = null, f_positionStrings = null, f_TRACKTO_TURNTO = null], ['instanceC' = null], 'org.allbinary.game.layer', class).

jmethod('JcRTSLayerSelectedLogHelper', s, jclinit, [],
    [nop,
        do(scall('JcRTSLayerLogHelper', jclinit, [])),
        set(sf('JcRTSLayerSelectedLogHelper', 'instanceC'), new('JcRTSLayerSelectedLogHelper', []))]).

jmethod('JcRTSLayerSelectedLogHelper', s, jnew, [],
    [ret(alloc('JcRTSLayerSelectedLogHelper', jinit_JcRTSLayerSelectedLogHelper, [], false))]).

jmethod('JcRTSLayerSelectedLogHelper', i, jinit_JcRTSLayerSelectedLogHelper, [],
    [do(nv(this, 'JcRTSLayerLogHelper', jinit_JcRTSLayerLogHelper, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_positionStrings), scall('JcPositionStrings', jm_getInstance, [])),
        set(fld(this, f_TRACKTO_TURNTO), "trackTo:turnTo")]).

    
jmethod('JcRTSLayerSelectedLogHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRTSLayerSelectedLogHelper', 'instanceC'))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_setClosestGeographicMapCellHistory, [l_associatedAdvancedRTSGameLayer, l_pathsList],
    [nop,
        if(any([and(ne(l_pathsList, null), not(inst(l_pathsList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcRTSLayerLogHelper', jm_setClosestGeographicMapCellHistory, [l_associatedAdvancedRTSGameLayer, l_pathsList]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START)])),
        do(send(l_stringBuffer, jm_appendint, [send(l_pathsList, jm_size, [])])),
        do(send(l_stringBuffer, jm_append, [" -> "])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_pathsList])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: setClosestGeographicMapCellHistory"]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_trackTo, [l_associatedAdvancedRTSGameLayer, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, l_reason],
    [nop,
        if(any([and(ne(l_nextUnvisitedPathGeographicMapCellPosition, null), not(inst(l_nextUnvisitedPathGeographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcRTSLayerLogHelper', jm_trackTo, [l_associatedAdvancedRTSGameLayer, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, l_reason]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_nextUnvisitedPathGeographicMapCellPosition])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_positionStrings), f_DX_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_dx])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_positionStrings), f_DY_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_dy])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [l_reason])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selected: trackTo"]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_turnTo, [l_associatedAdvancedRTSGameLayer, l_dx, l_dy, l_angleInfo, l_angle, l_movementAngle, l_evading, l_targetAngle],
    [nop,
        if(any([and(ne(l_angleInfo, null), not(inst(l_angleInfo, 'JcAngleInfo'))), and(ne(l_movementAngle, null), not(inst(l_movementAngle, 'JcNamedAngle')))]), [ret(sup(this, 'JcRTSLayerLogHelper', jm_turnTo, [l_associatedAdvancedRTSGameLayer, l_dx, l_dy, l_angleInfo, l_angle, l_movementAngle, l_evading, l_targetAngle]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" steering - "])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_positionStrings), f_DX_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_dx])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_positionStrings), f_DY_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [l_dy])),
        do(send(l_stringBuffer, jm_append, [" angle: "])),
        do(send(l_stringBuffer, jm_appendint, [l_angle])),
        do(send(l_stringBuffer, jm_append, [" movementAngle: "])),
        do(send(l_stringBuffer, jm_append, [fld(l_movementAngle, f_name)])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_FORWARD_SLASH)])),
        do(send(l_stringBuffer, jm_appendshort, [send(l_movementAngle, jm_getValue, [])])),
        if(ne(l_angleInfo, null), [
            local(l_angleIncrement, send(send(l_angleInfo, jm_getAngleIncrementInfo, []), jm_getAngleIncrement, [])),
            do(send(l_stringBuffer, jm_append, [" angleIncrement: "])),
            do(send(l_stringBuffer, jm_appendshort, [l_angleIncrement]))], []),
        do(send(l_stringBuffer, jm_append, [" Evading: "])),
        do(send(l_stringBuffer, jm_appendboolean, [l_evading])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_doneMoving, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - done moving 0,0"]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_closeEnough, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - close enough"]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_movingLeft, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - allow movingLeft"]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_movingRight, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - allow movingRight"]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_movingUp, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - allow movingUp"]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_movingDown, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - allow movingDown"]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_currentMoveEnded, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - correct angle, but movement not needed for current deltas so reseting movement angle"]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_evade, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - evade"]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_rotateLeft, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - rotating left"]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_rotateRight, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - rotating right"]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_handle, [l_associatedAdvancedRTSGameLayer, l_movementAngle],
    [nop,
        if(any([and(ne(l_movementAngle, null), not(inst(l_movementAngle, 'JcNamedAngle')))]), [ret(sup(this, 'JcRTSLayerLogHelper', jm_handle, [l_associatedAdvancedRTSGameLayer, l_movementAngle]))], []),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - movementAngle: "]), jm_append, [fld(l_movementAngle, f_name)]), jm_append, [fld(fld(this, f_commonSeps), f_FORWARD_SLASH)]), jm_appendshort, [send(l_movementAngle, jm_getValue, [])]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_noRotation, [l_associatedAdvancedRTSGameLayer],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [" steering - Do not rotate"]), jm_toString, []), this, fld(this, f_TRACKTO_TURNTO)]))]).

    
jmethod('JcRTSLayerSelectedLogHelper', i, jm_notOnPath, [l_associatedAdvancedRTSGameLayer, l_geographicMapCellHistory, l_currentGeographicMapCellPosition, l_pathList],
    [nop,
        if(any([and(ne(l_geographicMapCellHistory, null), not(inst(l_geographicMapCellHistory, 'JcGeographicMapCellHistory'))), and(ne(l_currentGeographicMapCellPosition, null), not(inst(l_currentGeographicMapCellPosition, 'JcGeographicMapCellPosition'))), and(ne(l_pathList, null), not(inst(l_pathList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcRTSLayerLogHelper', jm_notOnPath, [l_associatedAdvancedRTSGameLayer, l_geographicMapCellHistory, l_currentGeographicMapCellPosition, l_pathList]))], []),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_associatedAdvancedRTSGameLayer, jm_getName, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_appendint, [send(l_geographicMapCellHistory, jm_getTotalVisited, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [send(l_stringUtil, jm_toString, [l_currentGeographicMapCellPosition])]), jm_append, [" - trying to move but not on path: "]), jm_append, [send(l_stringUtil, jm_toString, [l_pathList])]), jm_toString, []), this, "turnTo"]))]).

