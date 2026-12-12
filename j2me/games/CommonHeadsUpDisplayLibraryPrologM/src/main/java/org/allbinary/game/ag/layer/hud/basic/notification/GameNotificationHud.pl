% Generated Code Do Not Modify

jclass('JcGameNotificationHud', 'JcBasicHud', ['JcGameNotificationListenerInterface'], [f_METHOD_NAME = null, f_lastGameNotificationEvent = null], ['NULL_GAME_NOTIFICATION' = null], 'org.allbinary.game.ag.layer.hud.basic.notification', class).

jmethod('JcGameNotificationHud', s, jclinit, [],
    [nop,
        do(scall('JcBasicHud', jclinit, [])),
        set(sf('JcGameNotificationHud', 'NULL_GAME_NOTIFICATION'), new('JcGameNotificationHud', [fld(scall('JcBasicHudFactory', jm_getInstance, []), f_TOPCENTER), fld(scall('JcBasicHudFactory', jm_getInstance, []), f_HORIZONTAL), 0, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED)]))]).

    
jmethod('JcGameNotificationHud', s, jnew, [l_location, l_direction, l_bufferZone, l_basicColor],
    [ret(alloc('JcGameNotificationHud', jinit_JcGameNotificationHud, [l_location, l_direction, l_bufferZone, l_basicColor], false))]).

jmethod('JcGameNotificationHud', i, jinit_JcGameNotificationHud, [l_location, l_direction, l_bufferZone, l_basicColor],
    [nop,
        do(nv(this, 'JcBasicHud', jinit_JcBasicHud, [l_location, l_direction, l_bufferZone, l_basicColor])),
        set(fld(this, f_METHOD_NAME), "onGameNotificationEvent"),
        set(fld(this, f_lastGameNotificationEvent), sf('JcGameNotification', 'NULL_GAME_NOTIFICATION_EVENT'))]).

    
jmethod('JcGameNotificationHud', i, jm_onEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicHud', jm_onEvent, [l_eventObject]))], []),
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcGameNotificationHud', i, jm_onGameNotificationEvent, [l_gameNotificationEvent],
    [nop,
        if(ne(fld(this, f_lastGameNotificationEvent), l_gameNotificationEvent), [
            set(fld(this, f_lastGameNotificationEvent), l_gameNotificationEvent),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_gameNotificationEvent, jm_getString, []), this, fld(this, f_METHOD_NAME)]))], []),
        do(send(this, jm_add, [send(l_gameNotificationEvent, jm_getString, []), send(l_gameNotificationEvent, jm_getSeconds, []), send(l_gameNotificationEvent, jm_getBasicColorP, []), send(l_gameNotificationEvent, jm_getPermanent, [])]))]).

    
jmethod('JcGameNotificationHud', i, jm_add, [l_string, l_seconds, l_basicColor, l_permanent],
    [nop]).

    
jmethod('JcGameNotificationHud', i, jm_processTick, [],
    [nop]).

    
jmethod('JcGameNotificationHud', i, jm_paint, [l_graphics],
    [nop]).

    
jmethod('JcGameNotificationHud', i, jm_clear, [],
    [nop]).

