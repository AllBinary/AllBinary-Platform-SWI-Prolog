% Generated Code Do Not Modify

jclass('JcNoGameNotificationHudSingleton', 'JObject', [], [f_logUtil = null, f_gameNotificationHud = null], ['instance' = null], 'org.allbinary.game.ag.layer.hud.basic.notification', class).

jmethod('JcNoGameNotificationHudSingleton', s, jclinit, [],
    [nop,
        set(sf('JcNoGameNotificationHudSingleton', 'instance'), new('JcNoGameNotificationHudSingleton', []))]).

    
jmethod('JcNoGameNotificationHudSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoGameNotificationHudSingleton', 'instance'))]).

    
jmethod('JcNoGameNotificationHudSingleton', s, jnew, [],
    [ret(alloc('JcNoGameNotificationHudSingleton', jinit_JcNoGameNotificationHudSingleton, [], false))]).

jmethod('JcNoGameNotificationHudSingleton', i, jinit_JcNoGameNotificationHudSingleton, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_gameNotificationHud), sf('JcGameNotificationHud', 'NULL_GAME_NOTIFICATION')),
        try([
            local(l_basicHudFactory, scall('JcBasicHudFactory', jm_getInstance, [])),
            set(fld(this, f_gameNotificationHud), new('JcNoGameGameNotificationHud', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR), l_e]))])], none)]).

    
jmethod('JcNoGameNotificationHudSingleton', i, jm_getGameNotificationHud, [],
    [nop,
        ret(fld(this, f_gameNotificationHud))]).

