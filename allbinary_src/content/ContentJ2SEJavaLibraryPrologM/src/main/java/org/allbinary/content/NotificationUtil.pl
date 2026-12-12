% Generated Code Do Not Modify

jclass('JcNotificationUtil', 'JObject', [], [f_notificationManager = null], ['SINGLETON' = null], 'org.allbinary.content', class).

jmethod('JcNotificationUtil', s, jclinit, [],
    [nop,
        set(sf('JcNotificationUtil', 'SINGLETON'), new('JcNotificationUtil', []))]).

jmethod('JcNotificationUtil', s, jnew, [],
    [ret(alloc('JcNotificationUtil', jinit_JcNotificationUtil, [], false))]).

jmethod('JcNotificationUtil', i, jinit_JcNotificationUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_notificationManager), send(send(scall('JcResourceUtil', jm_getInstance, []), jm_getContext, []), jm_getSystemService, [sf('JcContext', 'NOTIFICATION_SERVICE')]))]).

    
jmethod('JcNotificationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNotificationUtil', 'SINGLETON'))]).

    
jmethod('JcNotificationUtil', i, jm_notify, [l_command, l_resource, l_message],
    [nop,
        local(l_context, send(scall('JcResourceUtil', jm_getInstance, []), jm_getContext, [])),
        local(l_intent, send(scall('JcCommandUriAction', jm_getInstance, []), jm_getIntent, [l_command])),
        local(l_integer, send(scall('JcResourceUtil', jm_getInstance, []), jm_getResourceId, [l_resource])),
        local(l_notification, new('JcNotification', [send(l_integer, jm_intValue, []), l_message, rt(currentTimeMillis, [])])),
        local(l_pendingIntent, scall('JcPendingIntent', jm_getActivity, [l_context, 0, l_intent, 0])),
        do(send(l_notification, jm_setLatestEventInfo, [l_context, send(l_command, jm_getLabel, []), l_message, l_pendingIntent])),
        do(send(fld(this, f_notificationManager), jm_notify, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [l_command]), l_notification]))]).

