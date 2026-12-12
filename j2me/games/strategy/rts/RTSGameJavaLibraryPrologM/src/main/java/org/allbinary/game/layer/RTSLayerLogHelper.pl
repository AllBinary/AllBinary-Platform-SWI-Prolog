% Generated Code Do Not Modify

jclass('JcRTSLayerLogHelper', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.layer', class).

jmethod('JcRTSLayerLogHelper', s, jclinit, [],
    [nop,
        set(sf('JcRTSLayerLogHelper', 'instance'), new('JcRTSLayerLogHelper', []))]).

jmethod('JcRTSLayerLogHelper', s, jnew, [],
    [ret(alloc('JcRTSLayerLogHelper', jinit_JcRTSLayerLogHelper, [], false))]).

jmethod('JcRTSLayerLogHelper', i, jinit_JcRTSLayerLogHelper, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRTSLayerLogHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRTSLayerLogHelper', 'instance'))]).

    
jmethod('JcRTSLayerLogHelper', i, jm_setClosestGeographicMapCellHistory, [l_associatedAdvancedRTSGameLayer, l_pathsList],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_trackTo, [l_associatedAdvancedRTSGameLayer, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, l_reason],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_turnTo, [l_associatedAdvancedRTSGameLayer, l_dx, l_dy, l_angleInfo, l_angle, l_movementAngle, l_evading, l_targetAngle],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_doneMoving, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_closeEnough, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_movingLeft, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_movingRight, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_movingUp, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_movingDown, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_currentMoveEnded, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_evade, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_rotateLeft, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_rotateRight, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_handle, [l_associatedAdvancedRTSGameLayer, l_movementAngle],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_noRotation, [l_associatedAdvancedRTSGameLayer],
    [nop]).

    
jmethod('JcRTSLayerLogHelper', i, jm_notOnPath, [l_associatedAdvancedRTSGameLayer, l_geographicMapCellHistory, l_currentGeographicMapCellPosition, l_pathList],
    [nop]).

