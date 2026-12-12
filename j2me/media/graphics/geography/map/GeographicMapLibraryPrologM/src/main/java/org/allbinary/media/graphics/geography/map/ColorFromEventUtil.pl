% Generated Code Do Not Modify

jclass('JcColorFromEventUtil', 'JObject', [], [f_YELLOW = null, f_COLOR_INT = 0], ['instance' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcColorFromEventUtil', s, jclinit, [],
    [nop,
        set(sf('JcColorFromEventUtil', 'instance'), new('JcColorFromEventUtil', []))]).

jmethod('JcColorFromEventUtil', s, jnew, [],
    [ret(alloc('JcColorFromEventUtil', jinit_JcColorFromEventUtil, [], false))]).

jmethod('JcColorFromEventUtil', i, jinit_JcColorFromEventUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_YELLOW), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_YELLOW)),
        set(fld(this, f_COLOR_INT), send(fld(this, f_YELLOW), jm_intValue, []))]).

    
jmethod('JcColorFromEventUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcColorFromEventUtil', 'instance'))]).

    
jmethod('JcColorFromEventUtil', i, jm_getForegroundColor, [l_gameCanvasInterface],
    [nop,
        local(l_color, fld(this, f_YELLOW)),
        local(l_geographicMapCompositeInterface, send(l_gameCanvasInterface, jm_getLayerManager, [])),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        if(ne(l_geographicMapInterface, null), [
            local(l_foregroundBasicColor, send(l_geographicMapInterface, jm_getForegroundBasicColor, [])),
            set(l_color, l_foregroundBasicColor)], []),
        ret(l_color)]).

