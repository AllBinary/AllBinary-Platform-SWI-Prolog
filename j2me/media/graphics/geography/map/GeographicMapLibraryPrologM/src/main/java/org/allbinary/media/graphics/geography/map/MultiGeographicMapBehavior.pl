% Generated Code Do Not Modify

jclass('JcMultiGeographicMapBehavior', 'JObject', [], [], [], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcMultiGeographicMapBehavior', s, jclinit, [],
    [nop]).

jmethod('JcMultiGeographicMapBehavior', s, jnew, [],
    [ret(alloc('JcMultiGeographicMapBehavior', jinit_JcMultiGeographicMapBehavior, [], false))]).

jmethod('JcMultiGeographicMapBehavior', i, jinit_JcMultiGeographicMapBehavior, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMultiGeographicMapBehavior', i, jm_getCellTypeAt, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition],
    [nop,
        local(l_size, alen(l_geographicMapInterfaceArray)),
        local(l_cellType, sf('JcGeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE')),
        for([local(l_index, l_size)], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_cellType, send(idx(l_geographicMapInterfaceArray, l_index), jm_getCellTypeAt, [l_geographicMapCellPosition])),
            set(idx(l_geographicMapCellTypeArray, l_index), l_cellType)]),
        ret(l_geographicMapCellTypeArray)]).

