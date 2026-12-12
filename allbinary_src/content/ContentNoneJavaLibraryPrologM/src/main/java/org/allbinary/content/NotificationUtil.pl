% Generated Code Do Not Modify

jclass('JcNotificationUtil', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.content', class).

jmethod('JcNotificationUtil', s, jclinit, [],
    [nop,
        set(sf('JcNotificationUtil', 'SINGLETON'), new('JcNotificationUtil', []))]).

jmethod('JcNotificationUtil', s, jnew, [],
    [ret(alloc('JcNotificationUtil', jinit_JcNotificationUtil, [], false))]).

jmethod('JcNotificationUtil', i, jinit_JcNotificationUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNotificationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNotificationUtil', 'SINGLETON'))]).

    
jmethod('JcNotificationUtil', i, jm_notify, [l_command, l_resource, l_message],
    [nop]).

