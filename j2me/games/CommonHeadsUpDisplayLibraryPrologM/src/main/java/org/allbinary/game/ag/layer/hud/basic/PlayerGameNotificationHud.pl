% Generated Code Do Not Modify

jclass('JcPlayerGameNotificationHud', 'JcGameNotificationHud', ['JcUpdateMyFontInterface'], [f_gameTickTimeDelayHelper = null, f_EMPTY_STRING = null, f_displayInfo_PlayerGameNotificationHud = null, f_timeDelayHelper = null, f_circularIndexUtil = null, f_gameNotification = null, f_permanentGameNotification = null, f_setAndRemoveProcessor = null, f_nextUnremoveableProcessor = null, f_processor = null, f_PERMANENT_GAME_NOTIFICATION = null, f_lastString = null, f_string = null, f_point = null, f_width = 0], [], 'org.allbinary.game.ag.layer.hud.basic', class).

jmethod('JcPlayerGameNotificationHud', s, jclinit, [],
    [nop,
        do(scall('JcGameNotificationHud', jclinit, []))]).

    
jmethod('JcPlayerGameNotificationHud', s, jnew, [l_location, l_direction, l_bufferZone, l_basicColor],
    [ret(alloc('JcPlayerGameNotificationHud', jinit_JcPlayerGameNotificationHud, [l_location, l_direction, l_bufferZone, l_basicColor], false))]).

jmethod('JcPlayerGameNotificationHud', i, jinit_JcPlayerGameNotificationHud, [l_location, l_direction, l_bufferZone, l_basicColor],
    [nop,
        do(nv(this, 'JcGameNotificationHud', jinit_JcGameNotificationHud, [l_location, l_direction, l_bufferZone, l_basicColor])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_displayInfo_PlayerGameNotificationHud), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [0])),
        set(fld(this, f_gameNotification), new('JcGameNotification', [])),
        set(fld(this, f_permanentGameNotification), new('JcGameNotification', [])),
        set(fld(this, f_setAndRemoveProcessor), new('JcSetAndRemoveProcessor', [this])),
        set(fld(this, f_nextUnremoveableProcessor), new('JcNextUnremoveableProcessor', [this])),
        set(fld(this, f_processor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_PERMANENT_GAME_NOTIFICATION), "Permanent Game Notification: "),
        set(fld(this, f_lastString), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_string), fld(this, f_EMPTY_STRING)),
        set(fld(this, f_point), sf('JcCustomGPoint', 'NULL_CUSTOM_POINT')),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [0])),
        local(l_gameNotificationEventHandler, scall('JcGameNotificationEventHandler', jm_getInstance, [])),
        do(send(l_gameNotificationEventHandler, jm_removeAllListeners, [])),
        do(send(l_gameNotificationEventHandler, jm_addListenerInterface, [this]))]).

    
jmethod('JcPlayerGameNotificationHud', i, jm_updateMeasurement, [l_graphics],
    [nop,
        try([
            do(sup(this, 'JcGameNotificationHud', jm_updateMeasurement, [l_graphics])),
            local(l_font, send(l_graphics, jm_getFont, [])),
            set(fld(this, f_width), send(l_font, jm_stringWidth, [fld(this, f_string)])),
            do(send(fld(this, f_processor), jm_process, [])),
            set(fld(this, f_processor), scall('JcProcessor', jm_getInstance, []))], [c(['JcException'], l_e, [
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_UPDATE), l_e]))])], none)]).

    
jmethod('JcPlayerGameNotificationHud', i, jm_getPoint, [l_x, l_y],
    [nop,
        set(fld(this, f_point), scall('JcCustomGPoint', jm_getInstance3, [0, 0])),
        do(send(fld(this, f_point), jm_setX, [l_x])),
        do(send(fld(this, f_point), jm_setY, [l_y])),
        ret(fld(this, f_point))]).

    
jmethod('JcPlayerGameNotificationHud', i, jm_add, [l_string, l_seconds, l_basicColor, l_permanent],
    [nop,
        if(any([and(ne(l_seconds, null), not(inst(l_seconds, 'JcInteger'))), and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor'))), and(ne(l_permanent, null), not(inst(l_permanent, 'JcBoolean')))]), [ret(sup(this, 'JcGameNotificationHud', jm_add, [l_string, l_seconds, l_basicColor, l_permanent]))], []),
        if(send(l_permanent, jm_booleanValue, []), [
            if(ne(fld(this, f_lastString), l_string), [
                set(fld(this, f_lastString), l_string),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_PERMANENT_GAME_NOTIFICATION)]), jm_append, [l_string]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_ADD)]))], []),
            do(send(fld(this, f_permanentGameNotification), jm_add, [l_string, l_seconds, l_basicColor])),
            do(send(fld(this, f_circularIndexUtil), jm_setSize, [send(fld(this, f_permanentGameNotification), jm_getSize, [])]))], [
            do(send(fld(this, f_gameNotification), jm_add, [l_string, l_seconds, l_basicColor]))])]).

    
jmethod('JcPlayerGameNotificationHud', i, jm_processTick, [],
    [nop,
        if(send(fld(this, f_timeDelayHelper), jm_isTime, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)]), [
            local(l_gameAdState, send(scall('JcGameAdStateFactory', jm_getInstance, []), jm_getCurrentInstance, [])),
            if(send(l_gameAdState, jm_isShowingAtLocation, [send(this, jm_getLocation, [])]), [
                set(fld(this, f_offsetY), neg(i, 54))], [
                set(fld(this, f_offsetY), 0)]),
            if(cmp(gt, send(fld(this, f_gameNotification), jm_getSize, []), 0), [
                do(send(this, jm_setAndRemove, []))], [
                if(cmp(gt, send(fld(this, f_permanentGameNotification), jm_getSize, []), 0), [
                do(send(this, jm_setNextUnremoveable, []))], [
                set(fld(this, f_string), fld(this, f_EMPTY_STRING))])])], [])]).

    
jmethod('JcPlayerGameNotificationHud', i, jm_setAndRemove, [],
    [nop,
        set(fld(this, f_string), send(fld(fld(this, f_gameNotification), f_stringList), jm_removeAt, [0])),
        set(fld(this, f_processor), fld(this, f_setAndRemoveProcessor))]).

    
jmethod('JcPlayerGameNotificationHud', i, jm_setAndRemoveProcess, [],
    [nop,
        do(send(this, jm_setX, [bin(i, shr, bin(i, sub, send(fld(this, f_displayInfo_PlayerGameNotificationHud), jm_getLastWidth, []), fld(this, f_width)), 1)])),
        do(send(fld(this, f_point), jm_setX, [send(this, jm_getX, [])])),
        do(send(fld(this, f_point), jm_setY, [send(this, jm_getY, [])])),
        local(l_time, send(fld(fld(this, f_gameNotification), f_timeList), jm_removeAt, [0])),
        local(l_iTime, bin(i, mul, send(l_time, jm_intValue, []), 1000)),
        if(eq(l_iTime, 0), [
            set(l_iTime, 500)], []),
        set(fld(fld(this, f_timeDelayHelper), f_delay), l_iTime),
        do(send(this, jm_setBasicColorP, [send(fld(fld(this, f_gameNotification), f_colorList), jm_removeAt, [0])]))]).

    
jmethod('JcPlayerGameNotificationHud', i, jm_setNextUnremoveable, [],
    [nop,
        local(l_index, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        set(fld(this, f_string), idx(fld(fld(fld(this, f_permanentGameNotification), f_stringList), f_objectArray), l_index)),
        set(fld(this, f_processor), fld(this, f_nextUnremoveableProcessor))]).

    
jmethod('JcPlayerGameNotificationHud', i, jm_setNextUnremoveableProcess, [],
    [nop,
        local(l_index, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        do(send(this, jm_setX, [bin(i, shr, bin(i, sub, send(fld(this, f_displayInfo_PlayerGameNotificationHud), jm_getLastWidth, []), fld(this, f_width)), 1)])),
        do(send(fld(this, f_point), jm_setX, [send(this, jm_getX, [])])),
        do(send(fld(this, f_point), jm_setY, [send(this, jm_getY, [])])),
        local(l_time, idx(fld(fld(fld(this, f_permanentGameNotification), f_timeList), f_objectArray), l_index)),
        set(fld(fld(this, f_timeDelayHelper), f_delay), bin(i, mul, send(l_time, jm_intValue, []), 1000)),
        do(send(this, jm_setBasicColorP, [idx(fld(fld(fld(this, f_permanentGameNotification), f_colorList), f_objectArray), l_index)])),
        do(send(fld(this, f_circularIndexUtil), jm_next, []))]).

    
jmethod('JcPlayerGameNotificationHud', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_gameNotification), jm_clear, [])),
        do(send(fld(this, f_permanentGameNotification), jm_clear, []))]).

    
jmethod('JcPlayerGameNotificationHud', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcGameNotificationHud', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(sup(this, 'JcGameNotificationHud', jm_paintString, [l_graphics, fld(this, f_string)]))]).

