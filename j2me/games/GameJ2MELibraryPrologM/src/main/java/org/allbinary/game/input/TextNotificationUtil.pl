% Generated Code Do Not Modify

jclass('JcTextNotificationUtil', 'JObject', [], [f_TWO = null, f_FALSE = null, f_gameNotificationEventHandler = null], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcTextNotificationUtil', s, jclinit, [],
    [nop,
        set(sf('JcTextNotificationUtil', 'instance'), new('JcTextNotificationUtil', []))]).

jmethod('JcTextNotificationUtil', s, jnew, [],
    [ret(alloc('JcTextNotificationUtil', jinit_JcTextNotificationUtil, [], false))]).

jmethod('JcTextNotificationUtil', i, jinit_JcTextNotificationUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TWO), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [2])),
        set(fld(this, f_FALSE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)),
        set(fld(this, f_gameNotificationEventHandler), scall('JcGameNotificationEventHandler', jm_getInstance, []))]).

    
jmethod('JcTextNotificationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTextNotificationUtil', 'instance'))]).

    
jmethod('JcTextNotificationUtil', i, jm_fireError, [l_message],
    [nop,
        do(send(scall('JcPrimaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
        do(send(this, jm_fire, [l_message]))]).

    
jmethod('JcTextNotificationUtil', i, jm_fireNew, [l_message],
    [nop,
        do(send(scall('JcPrimaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcSelectSound', jm_getInstance, [])])),
        do(send(this, jm_fire, [l_message]))]).

    
jmethod('JcTextNotificationUtil', i, jm_fireSuccess, [l_message],
    [nop,
        do(send(scall('JcPrimaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcSelectSound', jm_getInstance, [])])),
        do(send(this, jm_fire, [l_message]))]).

    
jmethod('JcTextNotificationUtil', i, jm_fire, [l_message],
    [nop,
        local(l_gameNotificationEvent, new('JcGameNotificationEvent', [this, l_message, fld(this, f_TWO), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED), fld(this, f_FALSE)])),
        do(send(fld(this, f_gameNotificationEventHandler), jm_fireEvent, [l_gameNotificationEvent]))]).

