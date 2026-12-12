% Generated Code Do Not Modify

jclass('JcGeographicMapCellPositionEvent', 'JcAllBinaryEventObject', [], [f_geographicMapCellPosition = null], [], 'org.allbinary.media.graphics.geography.map.event', class).

jmethod('JcGeographicMapCellPositionEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcGeographicMapCellPositionEvent', s, jnew, [l_anyType, l_geographicMapCellPosition],
    [ret(alloc('JcGeographicMapCellPositionEvent', jinit_JcGeographicMapCellPositionEvent, [l_anyType, l_geographicMapCellPosition], false))]).

jmethod('JcGeographicMapCellPositionEvent', i, jinit_JcGeographicMapCellPositionEvent, [l_anyType, l_geographicMapCellPosition],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        set(fld(this, f_geographicMapCellPosition), fld(scall('JcCellPositionFactory', jm_getInstance, []), f_NONE)),
        set(fld(this, f_geographicMapCellPosition), l_geographicMapCellPosition)]).

    
jmethod('JcGeographicMapCellPositionEvent', i, jm_init, [l_anyType],
    [nop,
        do(send(this, jm_setSource, [l_anyType]))]).

    
jmethod('JcGeographicMapCellPositionEvent', i, jm_setGeographicMapCellPosition, [l_geographicMapCellPosition],
    [nop,
        set(fld(this, f_geographicMapCellPosition), l_geographicMapCellPosition)]).

    
jmethod('JcGeographicMapCellPositionEvent', i, jm_getGeographicMapCellPosition, [],
    [nop,
        ret(fld(this, f_geographicMapCellPosition))]).

    
jmethod('JcGeographicMapCellPositionEvent', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["CellPositionEvent: "])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nGeographicMapCellPosition: ")])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [send(this, jm_getGeographicMapCellPosition, [])])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

