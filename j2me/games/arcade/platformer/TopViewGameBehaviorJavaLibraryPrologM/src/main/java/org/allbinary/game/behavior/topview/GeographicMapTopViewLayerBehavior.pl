% Generated Code Do Not Modify

jclass('JcGeographicMapTopViewLayerBehavior', 'JcTopViewGameLayerBehavior', [], [], [], 'org.allbinary.game.behavior.topview', class).

jmethod('JcGeographicMapTopViewLayerBehavior', s, jclinit, [],
    [nop,
        do(scall('JcTopViewGameLayerBehavior', jclinit, []))]).

    
jmethod('JcGeographicMapTopViewLayerBehavior', s, jnew, [l_maxGravityActionIndex],
    [ret(alloc('JcGeographicMapTopViewLayerBehavior', jinit_JcGeographicMapTopViewLayerBehavior, [l_maxGravityActionIndex], false))]).

jmethod('JcGeographicMapTopViewLayerBehavior', i, jinit_JcGeographicMapTopViewLayerBehavior, [l_maxGravityActionIndex],
    [nop,
        do(nv(this, 'JcTopViewGameLayerBehavior', jinit_JcTopViewGameLayerBehavior, [l_maxGravityActionIndex]))]).

    
jmethod('JcGeographicMapTopViewLayerBehavior', i, jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y],
    [nop,
        ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))]).

    
jmethod('JcGeographicMapTopViewLayerBehavior', i, jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer],
    [nop,
        ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))]).

    
jmethod('JcGeographicMapTopViewLayerBehavior', i, jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPositionList, l_velocityProperties, l_layer],
    [nop,
        ret(sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))]).

    
jmethod('JcGeographicMapTopViewLayerBehavior', i, jm_gravity, [l_velocityProperties, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition],
    [nop]).

    
jmethod('JcGeographicMapTopViewLayerBehavior', i, jm_left, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer],
    [nop]).

    
jmethod('JcGeographicMapTopViewLayerBehavior', i, jm_move, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y],
    [nop,
        ret(false)]).

    
jmethod('JcGeographicMapTopViewLayerBehavior', i, jm_moveAndLand, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y],
    [nop]).

    
jmethod('JcGeographicMapTopViewLayerBehavior', i, jm_right, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer],
    [nop]).

    
jmethod('JcGeographicMapTopViewLayerBehavior', i, jm_hasSolidBlock, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray],
    [nop,
        local(l_size, alen(l_geographicMapInterfaceArray)),
        local(l_basicTopViewGeographicMapCellTypeFactory, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_basicTopViewGeographicMapCellTypeFactory, send(idx(l_geographicMapInterfaceArray, l_index), jm_getGeographicMapCellTypeFactory, [])),
            if(send(fld(l_basicTopViewGeographicMapCellTypeFactory, f_BLOCK_CELL_TYPE), jm_isType, [idx(l_geographicMapCellTypeArray, l_index)]), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcGeographicMapTopViewLayerBehavior', i, jm_isOffMap, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray],
    [nop,
        local(l_size, alen(l_geographicMapInterfaceArray)),
        local(l_basicTopViewGeographicMapCellTypeFactory, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_basicTopViewGeographicMapCellTypeFactory, send(idx(l_geographicMapInterfaceArray, l_index), jm_getGeographicMapCellTypeFactory, [])),
            if(send(fld(l_basicTopViewGeographicMapCellTypeFactory, f_OFF_MAP_CELL_TYPE), jm_isType, [idx(l_geographicMapCellTypeArray, l_index)]), [
                ret(true)], [])]),
        ret(false)]).

