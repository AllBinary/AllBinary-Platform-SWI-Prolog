% Generated Code Do Not Modify

jclass('JcGeographicMapCellPositionEventUtil', 'JObject', [], [f_geographicMapCellPositionEvent = null, f_geographicMapCellPositionEventHandler = null], [], 'org.allbinary.media.graphics.geography.map.event', class).

jmethod('JcGeographicMapCellPositionEventUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcGeographicMapCellPositionEventUtil', s, jnew, [l_anyType],
    [ret(alloc('JcGeographicMapCellPositionEventUtil', jinit_JcGeographicMapCellPositionEventUtil, [l_anyType], false))]).

jmethod('JcGeographicMapCellPositionEventUtil', i, jinit_JcGeographicMapCellPositionEventUtil, [l_anyType],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_geographicMapCellPositionEventHandler), scall('JcGeographicMapCellPositionEventHandler', jm_getInstance, [])),
        set(fld(this, f_geographicMapCellPositionEvent), new('JcGeographicMapCellPositionEvent', [l_anyType, fld(scall('JcCellPositionFactory', jm_getInstance, []), f_NONE)]))]).

    
jmethod('JcGeographicMapCellPositionEventUtil', i, jm_update, [l_geographicMapCellPositionTracking],
    [nop,
        do(send(fld(this, f_geographicMapCellPositionEvent), jm_setGeographicMapCellPosition, [send(l_geographicMapCellPositionTracking, jm_getCurrentGeographicMapCellPosition, [])])),
        do(send(fld(this, f_geographicMapCellPositionEventHandler), jm_fireEvent, [fld(this, f_geographicMapCellPositionEvent)]))]).

    
jmethod('JcGeographicMapCellPositionEventUtil', i, jm_remove, [l_geographicMapCellPositionTracking],
    [nop,
        do(send(fld(this, f_geographicMapCellPositionEvent), jm_setGeographicMapCellPosition, [send(l_geographicMapCellPositionTracking, jm_getCurrentGeographicMapCellPosition, [])])),
        do(send(fld(this, f_geographicMapCellPositionEventHandler), jm_fireRemoveEvent, [fld(this, f_geographicMapCellPositionEvent)]))]).

