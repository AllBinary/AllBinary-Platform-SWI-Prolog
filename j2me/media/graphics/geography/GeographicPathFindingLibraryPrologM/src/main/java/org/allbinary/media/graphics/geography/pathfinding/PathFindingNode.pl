% Generated Code Do Not Modify

jclass('JcPathFindingNode', 'JObject', [], [f_parent = null, f_geographicMapCellPosition = null], [], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathFindingNode', s, jclinit, [],
    [nop]).

    
jmethod('JcPathFindingNode', s, jnew, [l_parent, l_geographicMapCellPosition],
    [ret(alloc('JcPathFindingNode', jinit_JcPathFindingNode, [l_parent, l_geographicMapCellPosition], false))]).

jmethod('JcPathFindingNode', i, jinit_JcPathFindingNode, [l_parent, l_geographicMapCellPosition],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_parent), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(fld(this, f_geographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_parent), l_parent),
        do(send(this, jm_setGeographicMapCellPositionP, [l_geographicMapCellPosition])),
        if(eq(fld(this, f_geographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            throw(new('JcException', ["No GeographicMapCellPosition"]))], [])]).

    
jmethod('JcPathFindingNode', i, jm_getParentP, [],
    [nop,
        ret(fld(this, f_parent))]).

    
jmethod('JcPathFindingNode', i, jm_setGeographicMapCellPositionP, [l_geographicMapCellPosition],
    [nop,
        set(fld(this, f_geographicMapCellPosition), l_geographicMapCellPosition)]).

    
jmethod('JcPathFindingNode', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getClass, []), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_COLON_SEP)])),
        do(send(l_stringBuffer, jm_append, [" Path: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_geographicMapCellPosition), jm_toString, [])])),
        local(l_pathFindingNode, send(this, jm_getParentP, [])),
        while(ne(l_pathFindingNode, null), [
            do(send(l_stringBuffer, jm_append, [send(fld(l_pathFindingNode, f_geographicMapCellPosition), jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
            set(l_pathFindingNode, send(l_pathFindingNode, jm_getParentP, []))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

