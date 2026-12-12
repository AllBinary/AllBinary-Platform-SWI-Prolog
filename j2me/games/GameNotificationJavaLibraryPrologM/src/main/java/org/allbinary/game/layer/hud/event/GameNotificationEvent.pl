% Generated Code Do Not Modify

jclass('JcGameNotificationEvent', 'JcAllBinaryEventObject', [], [f_string = null, f_seconds = null, f_basicColor = null, f_removeable = null], [], 'org.allbinary.game.layer.hud.event', class).

jmethod('JcGameNotificationEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcGameNotificationEvent', s, jnew, [l_anyType, l_string, l_seconds, l_basicColor, l_permanent],
    [ret(alloc('JcGameNotificationEvent', jinit_JcGameNotificationEvent, [l_anyType, l_string, l_seconds, l_basicColor, l_permanent], false))]).

jmethod('JcGameNotificationEvent', i, jinit_JcGameNotificationEvent, [l_anyType, l_string, l_seconds, l_basicColor, l_permanent],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        set(fld(this, f_string), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK)),
        do(send(this, jm_setString, [l_string])),
        set(fld(this, f_seconds), l_seconds),
        do(send(this, jm_setBasicColorP, [l_basicColor])),
        set(fld(this, f_removeable), l_permanent)]).

    
jmethod('JcGameNotificationEvent', i, jm_getString, [],
    [nop,
        ret(fld(this, f_string))]).

    
jmethod('JcGameNotificationEvent', i, jm_getSeconds, [],
    [nop,
        ret(fld(this, f_seconds))]).

    
jmethod('JcGameNotificationEvent', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

    
jmethod('JcGameNotificationEvent', i, jm_getPermanent, [],
    [nop,
        ret(fld(this, f_removeable))]).

    
jmethod('JcGameNotificationEvent', i, jm_setString, [l_string],
    [nop,
        set(fld(this, f_string), l_string)]).

    
jmethod('JcGameNotificationEvent', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        set(fld(this, f_basicColor), l_basicColor)]).

