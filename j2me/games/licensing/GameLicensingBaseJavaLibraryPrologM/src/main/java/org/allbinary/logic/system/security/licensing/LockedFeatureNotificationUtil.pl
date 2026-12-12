% Generated Code Do Not Modify

jclass('JcLockedFeatureNotificationUtil', 'JObject', [], [f_gameNotificationEvent = null], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLockedFeatureNotificationUtil', s, jclinit, [],
    [nop,
        set(sf('JcLockedFeatureNotificationUtil', 'instance'), new('JcLockedFeatureNotificationUtil', []))]).

jmethod('JcLockedFeatureNotificationUtil', s, jnew, [],
    [ret(alloc('JcLockedFeatureNotificationUtil', jinit_JcLockedFeatureNotificationUtil, [], false))]).

jmethod('JcLockedFeatureNotificationUtil', i, jinit_JcLockedFeatureNotificationUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_gameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcLicenseStrings', jm_getInstance, []), f_LOCKED), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [3]), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)]))]).

    
jmethod('JcLockedFeatureNotificationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLockedFeatureNotificationUtil', 'instance'))]).

    
jmethod('JcLockedFeatureNotificationUtil', i, jm_fire, [],
    [nop,
        do(send(scall('JcPrimaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
        do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_gameNotificationEvent)]))]).

    
jmethod('JcLockedFeatureNotificationUtil', i, jm_fireWithColor, [l_basicColor],
    [nop,
        do(send(scall('JcPrimaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
        do(send(fld(this, f_gameNotificationEvent), jm_setBasicColorP, [l_basicColor])),
        do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_gameNotificationEvent)]))]).

