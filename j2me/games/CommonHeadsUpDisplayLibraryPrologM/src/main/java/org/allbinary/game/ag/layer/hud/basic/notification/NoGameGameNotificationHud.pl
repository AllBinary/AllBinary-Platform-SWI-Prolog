% Generated Code Do Not Modify

jclass('JcNoGameGameNotificationHud', 'JcGameNotificationHud', [], [], [], 'org.allbinary.game.ag.layer.hud.basic.notification', class).

jmethod('JcNoGameGameNotificationHud', s, jclinit, [],
    [nop,
        do(scall('JcGameNotificationHud', jclinit, []))]).

    
jmethod('JcNoGameGameNotificationHud', s, jnew, [],
    [ret(alloc('JcNoGameGameNotificationHud', jinit_JcNoGameGameNotificationHud, [], false))]).

jmethod('JcNoGameGameNotificationHud', i, jinit_JcNoGameGameNotificationHud, [],
    [nop,
        do(nv(this, 'JcGameNotificationHud', jinit_JcGameNotificationHud, [fld(scall('JcBasicHudFactory', jm_getInstance, []), f_TOPCENTER), fld(scall('JcBasicHudFactory', jm_getInstance, []), f_HORIZONTAL), 2, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED)])),
        set(fld(this, f_updateMaxWidth), 40),
        set(fld(this, f_updateMaxHeight), 14)]).

