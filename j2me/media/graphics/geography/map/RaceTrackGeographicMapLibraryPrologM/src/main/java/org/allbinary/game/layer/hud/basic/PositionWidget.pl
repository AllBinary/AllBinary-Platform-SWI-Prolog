% Generated Code Do Not Modify

jclass('JcPositionWidget', 'JcBasicHud', [], [f_position = 0, f_positionString = null], [], 'org.allbinary.game.layer.hud.basic', class).

jmethod('JcPositionWidget', s, jclinit, [],
    [nop,
        do(scall('JcBasicHud', jclinit, []))]).

    
jmethod('JcPositionWidget', s, jnew, [l_position, l_location, l_direction, l_basicColor],
    [ret(alloc('JcPositionWidget', jinit_JcPositionWidget, [l_position, l_location, l_direction, l_basicColor], false))]).

jmethod('JcPositionWidget', i, jinit_JcPositionWidget, [l_position, l_location, l_direction, l_basicColor],
    [nop,
        do(nv(this, 'JcBasicHud', jinit_JcBasicHud, [l_location, l_direction, 2, l_basicColor])),
        set(fld(this, f_positionString), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_updateMaxHeight), 10),
        set(fld(this, f_updateMaxWidth), 40)]).

    
jmethod('JcPositionWidget', i, jm_get, [],
    [nop,
        ret(fld(this, f_position))]).

    
jmethod('JcPositionWidget', i, jm_set, [l_position],
    [nop,
        set(fld(this, f_position), l_position),
        set(fld(this, f_positionString), scall('JcPositionWidget', jm_toString, [send(this, jm_get, [])]))]).

    
jmethod('JcPositionWidget', i, jm_paint, [l_graphics],
    [nop,
        do(sup(this, 'JcBasicHud', jm_paintString, [l_graphics, fld(this, f_positionString)]))]).

    
jmethod('JcPositionWidget', s, jm_toString, [l_position],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [str(l_position)])),
        if(eq(l_position, 1), [
            do(send(l_stringBuffer, jm_append, ["st"]))], [
            if(eq(l_position, 2), [
            do(send(l_stringBuffer, jm_append, ["nd"]))], [
            if(eq(l_position, 3), [
            do(send(l_stringBuffer, jm_append, ["rd"]))], [
            do(send(l_stringBuffer, jm_append, ["th"]))])])]),
        ret(send(l_stringBuffer, jm_toString, []))]).

