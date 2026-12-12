% Generated Code Do Not Modify

jclass('JcLayerPlacer', 'JObject', [], [f_enumerationUtil = null, f_layerInterfaceVisitor = null, f_dimension = null], [], 'org.allbinary.game.layer', class).

jmethod('JcLayerPlacer', s, jclinit, [],
    [nop]).

    
jmethod('JcLayerPlacer', s, jnew, [l_layerInterfaceVisitor, l_dimension],
    [ret(alloc('JcLayerPlacer', jinit_JcLayerPlacer, [l_layerInterfaceVisitor, l_dimension], false))]).

jmethod('JcLayerPlacer', i, jinit_JcLayerPlacer, [l_layerInterfaceVisitor, l_dimension],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_enumerationUtil), scall('JcEnumerationUtil', jm_getInstance, [])),
        set(fld(this, f_layerInterfaceVisitor), l_layerInterfaceVisitor),
        set(fld(this, f_dimension), l_dimension)]).

    
jmethod('JcLayerPlacer', i, jm_processList, [l_list],
    [nop,
        local(l_size, send(l_list, jm_size, [])),
        local(l_layerPlacementInterface, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_layerPlacementInterface, idx(fld(l_list, f_objectArray), l_index)),
            do(send(this, jm_process, [l_layerPlacementInterface]))])]).

    
jmethod('JcLayerPlacer', i, jm_process, [l_layerPlacementInterface],
    [nop,
        local(l_relativePoint, send(this, jm_getPoint, [l_layerPlacementInterface])),
        local(l_layerInterfaceFactory, scall('JcLayerInterfaceFactory', jm_getInstance, [])),
        local(l_hashtable, send(l_layerPlacementInterface, jm_getInstance, [])),
        local(l_enumeration, send(l_hashtable, jm_keys, [])),
        local(l_point, null),
        local(l_layerHashtable, null),
        local(l_x, 0),
        local(l_y, 0),
        local(l_z, 0),
        local(l_layerInterface, null),
        while(send(fld(this, f_enumerationUtil), jm_hasMoreElements, [l_enumeration]), [
            set(l_point, send(fld(this, f_enumerationUtil), jm_nextElement, [l_enumeration])),
            set(l_layerHashtable, send(l_hashtable, jm_get, [l_point])),
            set(l_x, bin(i, add, send(l_point, jm_getX, []), send(l_relativePoint, jm_getX, []))),
            set(l_y, bin(i, add, send(l_point, jm_getY, []), send(l_relativePoint, jm_getY, []))),
            set(l_z, bin(i, add, send(l_point, jm_getZ, []), send(l_relativePoint, jm_getZ, []))),
            set(l_layerInterface, send(l_layerInterfaceFactory, jm_getNexInstance, [l_layerHashtable, l_x, l_y, l_z])),
            do(send(fld(this, f_layerInterfaceVisitor), jm_visit, [l_layerInterface]))])]).

    
jmethod('JcLayerPlacer', i, jm_getPoint, [l_layerPlacementInterface],
    [nop,
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        local(l_layerPlacementType, send(l_layerPlacementInterface, jm_getLayerType, [])),
        if(eq(l_layerPlacementType, fld(scall('JcLayerPlacementTypeFactory', jm_getInstance, []), f_MAP)), [
            local(l_width, send(l_layerPlacementInterface, jm_getWidth, [])),
            local(l_height, send(l_layerPlacementInterface, jm_getHeight, [])),
            local(l_x, bin(i, div, bin(i, sub, send(fld(this, f_dimension), jm_getX, []), l_width), 2)),
            local(l_y, bin(i, div, bin(i, sub, send(fld(this, f_dimension), jm_getY, []), l_height), 2)),
            ret(send(l_pointFactory, jm_createXY, [l_x, l_y]))], [
            if(eq(l_layerPlacementType, fld(scall('JcLayerPlacementTypeFactory', jm_getInstance, []), f_UP)), [
            local(l_width, send(l_layerPlacementInterface, jm_getWidth, [])),
            local(l_height, send(l_layerPlacementInterface, jm_getHeight, [])),
            local(l_x, bin(i, div, bin(i, sub, send(fld(this, f_dimension), jm_getX, []), l_width), 2)),
            local(l_y, neg(i, l_height)),
            ret(send(l_pointFactory, jm_createXY, [l_x, l_y]))], [
            throw(new('JcException', ["PlacementType Not Recognized"]))])])]).

