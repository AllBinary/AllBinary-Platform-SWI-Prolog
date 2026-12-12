% Generated Code Do Not Modify

jclass('JcPlayerTopViewCharacterBehavior', 'JcTopViewCharacterBehavior', [], [f_logUtil = null], [], 'org.allbinary.game.behavior.topview', class).

jmethod('JcPlayerTopViewCharacterBehavior', s, jclinit, [],
    [nop,
        do(scall('JcTopViewCharacterBehavior', jclinit, []))]).

jmethod('JcPlayerTopViewCharacterBehavior', s, jnew, [],
    [ret(alloc('JcPlayerTopViewCharacterBehavior', jinit_JcPlayerTopViewCharacterBehavior, [], false))]).

jmethod('JcPlayerTopViewCharacterBehavior', i, jinit_JcPlayerTopViewCharacterBehavior, [],
    [do(nv(this, 'JcTopViewCharacterBehavior', jinit_JcTopViewCharacterBehavior, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPlayerTopViewCharacterBehavior', i, jm_terrainEvent, [l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellPosition],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryLayer'))), and(ne(l_direction, null), not(inst(l_direction, 'JcDirection'))), and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcTopViewCharacterBehavior', jm_terrainEvent, [l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellPosition]))], []),
        do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_fireEvent, [send(scall('JcTrackingEventCircularStaticPool', jm_getInstance, []), jm_getNextInstance, [l_layer])]))]).

    
jmethod('JcPlayerTopViewCharacterBehavior', i, jm_terrainMove, [l_layer, l_geographicMapInterfaceArray, l_x, l_y],
    [nop,
        if(any([and(ne(l_layer, null), not(inst(l_layer, 'JcAllBinaryLayer')))]), [ret(sup(this, 'JcTopViewCharacterBehavior', jm_terrainMove, [l_layer, l_geographicMapInterfaceArray, l_x, l_y]))], []),
        local(l_basicGeographicMapUtil, scall('JcBasicGeographicMapUtil', jm_getInstance, [])),
        do(send(l_basicGeographicMapUtil, jm_setPosition, [l_geographicMapInterfaceArray, l_x, l_y]))]).

    
jmethod('JcPlayerTopViewCharacterBehavior', i, jm_moveIfOnScreen, [l_layer, l_ax, l_ay],
    [nop]).

    
jmethod('JcPlayerTopViewCharacterBehavior', i, jm_isTiledLayerMoveable, [l_terrainTiledLayer, l_x, l_y],
    [nop,
        ret(and(or(cmp(lt, bin(i, add, send(l_terrainTiledLayer, jm_getXP, []), send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_getLastWidth, [])), send(l_terrainTiledLayer, jm_getWidth, [])), cmp(lt, l_x, 0)), or(cmp(gt, send(l_terrainTiledLayer, jm_getXP, []), 0), cmp(gt, l_x, 0))))]).

