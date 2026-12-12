% Generated Code Do Not Modify

jclass('JcBasicAIProcessor', 'JObject', [], [f_name = null, f_geographicMapCellHistory = null, f_geographicMapCellPositionBasicArrayList = null, f_geographicMapCellPathHistoryInfo = null, f_basicAI = null, f_geographicMapDirectionUtil = null], [], 'org.allbinary.game.ai.path', class).

jmethod('JcBasicAIProcessor', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicAIProcessor', s, jnew, [l_name, l_geographicMapCellHistory, l_geographicMapCellPathHistoryInfo, l_chosenPathList, l_angleInfo, l_seed],
    [ret(alloc('JcBasicAIProcessor', jinit_JcBasicAIProcessor, [l_name, l_geographicMapCellHistory, l_geographicMapCellPathHistoryInfo, l_chosenPathList, l_angleInfo, l_seed], false))]).

jmethod('JcBasicAIProcessor', i, jinit_JcBasicAIProcessor, [l_name, l_geographicMapCellHistory, l_geographicMapCellPathHistoryInfo, l_chosenPathList, l_angleInfo, l_seed],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_geographicMapDirectionUtil), scall('JcGeographicMapDirectionUtil', jm_getInstance, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_geographicMapCellHistory), l_geographicMapCellHistory),
        set(fld(this, f_geographicMapCellPositionBasicArrayList), l_chosenPathList),
        set(fld(this, f_geographicMapCellPathHistoryInfo), l_geographicMapCellPathHistoryInfo),
        do(send(this, jm_setName, [l_name])),
        do(send(this, jm_setNewPath, [l_geographicMapCellHistory, l_chosenPathList])),
        set(fld(this, f_basicAI), new('JcBasicDirectionAIHelper', [send(this, jm_getName, []), l_angleInfo]))]).

    
jmethod('JcBasicAIProcessor', i, jm_setNewPath, [l_geographicMapCellHistory, l_chosenPathList],
    [nop,
        do(send(this, jm_setGeographicMapCellHistory, [l_geographicMapCellHistory])),
        set(fld(this, f_geographicMapCellPositionBasicArrayList), l_chosenPathList),
        do(send(this, jm_init, []))]).

    
jmethod('JcBasicAIProcessor', i, jm_init, [],
    [nop,
        set(fld(this, f_geographicMapCellPathHistoryInfo), new('JcGeographicMapCellPathHistoryInfo', [])),
        do(send(fld(this, f_geographicMapCellPathHistoryInfo), jm_setPreviousOnPathGeographicMapCellPosition, [send(fld(this, f_geographicMapCellPositionBasicArrayList), jm_get, [bin(i, sub, send(fld(this, f_geographicMapCellPositionBasicArrayList), jm_size, []), 1)])])),
        do(send(fld(this, f_geographicMapCellPathHistoryInfo), jm_setNextOnPathGeographicMapCellPosition, [send(fld(this, f_geographicMapCellPositionBasicArrayList), jm_get, [bin(i, sub, send(fld(this, f_geographicMapCellPositionBasicArrayList), jm_size, []), 1)])])),
        do(send(this, jm_update, []))]).

    
jmethod('JcBasicAIProcessor', i, jm_goTowardNextChosenOnPathPosition, [l_currentGeographicMapCellPosition],
    [nop,
        local(l_keyDirection, neg(i, 1)),
        local(l_goToGeographicMapCellPosition, send(fld(this, f_geographicMapCellPathHistoryInfo), jm_getNextChosenOnPathGeographicMapCellPosition, [])),
        local(l_geographicMapDirectionData, send(fld(this, f_geographicMapDirectionUtil), jm_getDirectionFromCellPositionToAdjacentCellPosition, [l_currentGeographicMapCellPosition, l_goToGeographicMapCellPosition])),
        if(eq(l_geographicMapDirectionData, fld(scall('JcDirectionFactory', jm_getInstance, []), f_NOT_BORDERED_WITH)), [
            set(l_geographicMapDirectionData, send(fld(this, f_geographicMapDirectionUtil), jm_getDirectionFromCellPositionToCellPosition, [l_currentGeographicMapCellPosition, l_goToGeographicMapCellPosition]))], []),
        set(l_keyDirection, send(fld(this, f_basicAI), jm_getAIKeyPressedFromDirection, [l_geographicMapDirectionData])),
        ret(l_keyDirection)]).

    
jmethod('JcBasicAIProcessor', i, jm_update, [],
    [nop,
        do(send(fld(this, f_geographicMapCellPathHistoryInfo), jm_setNextUnvisitedOnPathGeographicMapCellPosition, [send(send(this, jm_getGeographicMapCellHistory, []), jm_getFirstUnvisited, [])])),
        do(send(fld(this, f_geographicMapCellPathHistoryInfo), jm_setNextChosenOnPathGeographicMapCellPosition, [send(fld(this, f_geographicMapCellPathHistoryInfo), jm_getNextUnvisitedOnPathGeographicMapCellPosition, [])]))]).

    
jmethod('JcBasicAIProcessor', i, jm_processAI, [l_myManager, l_currentGeographicMapCellPosition],
    [nop,
        local(l_keyDirection, neg(i, 1)),
        if(send(fld(this, f_geographicMapCellPositionBasicArrayList), jm_contains, [l_currentGeographicMapCellPosition]), [
            do(send(this, jm_update, [])),
            set(l_keyDirection, send(this, jm_goTowardNextChosenOnPathPosition, [l_currentGeographicMapCellPosition])),
            do(send(fld(this, f_geographicMapCellPathHistoryInfo), jm_setPreviousOnPathGeographicMapCellPosition, [l_currentGeographicMapCellPosition]))], [
            set(l_keyDirection, send(this, jm_goTowardNextChosenOnPathPosition, [l_currentGeographicMapCellPosition]))]),
        ret(l_keyDirection)]).

    
jmethod('JcBasicAIProcessor', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcBasicAIProcessor', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcBasicAIProcessor', i, jm_getGeographicMapCellPathHistoryInfo, [],
    [nop,
        ret(fld(this, f_geographicMapCellPathHistoryInfo))]).

    
jmethod('JcBasicAIProcessor', i, jm_setGeographicMapCellPathHistoryInfo, [l_geographicMapCellPathHistoryInfo],
    [nop,
        set(fld(this, f_geographicMapCellPathHistoryInfo), l_geographicMapCellPathHistoryInfo)]).

    
jmethod('JcBasicAIProcessor', i, jm_getGeographicMapCellHistory, [],
    [nop,
        ret(fld(this, f_geographicMapCellHistory))]).

    
jmethod('JcBasicAIProcessor', i, jm_setGeographicMapCellHistory, [l_geographicMapCellHistory],
    [nop,
        set(fld(this, f_geographicMapCellHistory), l_geographicMapCellHistory)]).

