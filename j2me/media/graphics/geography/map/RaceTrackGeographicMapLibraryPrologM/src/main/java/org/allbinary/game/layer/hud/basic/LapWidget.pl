% Generated Code Do Not Modify

jclass('JcLapWidget', 'JcBasicHud', [], [f_LAP_STR = null, f_OF_STR = null, f_string = null], [], 'org.allbinary.game.layer.hud.basic', class).

jmethod('JcLapWidget', s, jclinit, [],
    [nop,
        do(scall('JcBasicHud', jclinit, []))]).

    
jmethod('JcLapWidget', s, jnew, [l_location, l_direction, l_basicColor],
    [ret(alloc('JcLapWidget', jinit_JcLapWidget, [l_location, l_direction, l_basicColor], false))]).

jmethod('JcLapWidget', i, jinit_JcLapWidget, [l_location, l_direction, l_basicColor],
    [nop,
        do(nv(this, 'JcBasicHud', jinit_JcBasicHud, [l_location, l_direction, 2, l_basicColor])),
        set(fld(this, f_LAP_STR), "Lap "),
        set(fld(this, f_OF_STR), " of "),
        set(fld(this, f_string), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_updateMaxHeight), 15),
        set(fld(this, f_updateMaxWidth), 40)]).

    
jmethod('JcLapWidget', i, jm_update, [l_lapInfo],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_LAP_STR)])),
        do(send(l_stringBuffer, jm_appendint, [send(l_lapInfo, jm_getCurrentLap, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_OF_STR)])),
        do(send(l_stringBuffer, jm_appendint, [send(l_lapInfo, jm_getTotalLaps, [])])),
        set(fld(this, f_string), send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcLapWidget', i, jm_paint, [l_graphics],
    [nop,
        do(sup(this, 'JcBasicHud', jm_paintString, [l_graphics, fld(this, f_string)]))]).

