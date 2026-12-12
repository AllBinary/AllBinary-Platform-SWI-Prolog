% Generated Code Do Not Modify

jclass('JcTopViewCharacterBehavior', 'JObject', [], [], [], 'org.allbinary.game.behavior.topview', class).

jmethod('JcTopViewCharacterBehavior', s, jclinit, [],
    [nop]).

jmethod('JcTopViewCharacterBehavior', s, jnew, [],
    [ret(alloc('JcTopViewCharacterBehavior', jinit_JcTopViewCharacterBehavior, [], false))]).

jmethod('JcTopViewCharacterBehavior', i, jinit_JcTopViewCharacterBehavior, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTopViewCharacterBehavior', i, jm_terrainEvent, [l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellPosition],
    [nop]).

    
jmethod('JcTopViewCharacterBehavior', i, jm_terrainMove, [l_layer, l_geographicMapInterfaceArray, l_x, l_y],
    [nop]).

    
jmethod('JcTopViewCharacterBehavior', i, jm_hasSolidBlock, [l_geographicMapInterfaceArray, l_geographicMapCellTypeArray],
    [nop,
        local(l_size, alen(l_geographicMapInterfaceArray)),
        local(l_basicTopViewGeographicMapCellTypeFactory, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_basicTopViewGeographicMapCellTypeFactory, send(idx(l_geographicMapInterfaceArray, l_index), jm_getGeographicMapCellTypeFactory, [])),
            if(send(fld(l_basicTopViewGeographicMapCellTypeFactory, f_BLOCK_CELL_TYPE), jm_isType, [idx(l_geographicMapCellTypeArray, l_index)]), [
                ret(true)], [])]),
        ret(false)]).

