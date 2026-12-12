% Generated Code Do Not Modify

jclass('JcGameNotification', 'JObject', [], [f_stringList = null, f_timeList = null, f_colorList = null], ['NULL_GAME_NOTIFICATION_EVENT' = null], 'org.allbinary.game.ag.layer.hud.basic.notification', class).

jmethod('JcGameNotification', s, jclinit, [],
    [nop,
        set(sf('JcGameNotification', 'NULL_GAME_NOTIFICATION_EVENT'), new('JcGameNotificationEvent', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), 0, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)]))]).

jmethod('JcGameNotification', s, jnew, [],
    [ret(alloc('JcGameNotification', jinit_JcGameNotification, [], false))]).

jmethod('JcGameNotification', i, jinit_JcGameNotification, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_stringList), new('JcBasicArrayListD', [])),
        set(fld(this, f_timeList), new('JcBasicArrayListD', [])),
        set(fld(this, f_colorList), new('JcBasicArrayListD', []))]).

    
jmethod('JcGameNotification', i, jm_add, [l_string, l_seconds, l_basicColor],
    [nop,
        if(not(send(fld(this, f_stringList), jm_contains, [l_string])), [
            do(send(fld(this, f_stringList), jm_add, [l_string])),
            do(send(fld(this, f_timeList), jm_add, [l_seconds])),
            do(send(fld(this, f_colorList), jm_add, [l_basicColor]))], [])]).

    
jmethod('JcGameNotification', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_stringList), jm_clear, [])),
        do(send(fld(this, f_timeList), jm_clear, [])),
        do(send(fld(this, f_colorList), jm_clear, []))]).

    
jmethod('JcGameNotification', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_stringList), jm_size, []))]).

