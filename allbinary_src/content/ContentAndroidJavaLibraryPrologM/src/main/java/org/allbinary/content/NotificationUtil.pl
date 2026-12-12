% Generated Code Do Not Modify

jclass('JcNotificationUtil', 'JObject', [], [f_logUtil = null, f_notificationManager = null, f_notificationBuilder = null], ['SINGLETON' = null], 'org.allbinary.content', class).

jmethod('JcNotificationUtil', s, jclinit, [],
    [nop,
        set(sf('JcNotificationUtil', 'SINGLETON'), new('JcNotificationUtil', []))]).

    
jmethod('JcNotificationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNotificationUtil', 'SINGLETON'))]).

    
jmethod('JcNotificationUtil', s, jnew, [],
    [ret(alloc('JcNotificationUtil', jinit_JcNotificationUtil, [], false))]).

jmethod('JcNotificationUtil', i, jinit_JcNotificationUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_notificationManager), send(send(scall('JcResourceUtil', jm_getInstance, []), jm_getContext, []), jm_getSystemService, [sf('JcContext', 'NOTIFICATION_SERVICE')])),
        local(l_SDK_VERSION, send(scall('JcAndroidInfoFactory', jm_getInstance, []), jm_getVersion, [])),
        if(cmp(gt, l_SDK_VERSION, 22), [
            set(fld(this, f_notificationBuilder), new('JcNotificationBuilderAPI23', []))], [
            set(fld(this, f_notificationBuilder), sf('JcNotificationBuilder', 'NULL_NOTIFICATION_BUILDER'))])]).

    
jmethod('JcNotificationUtil', i, jm_notify, [l_command, l_resource, l_message],
    [nop,
        local(l_context, send(scall('JcResourceUtil', jm_getInstance, []), jm_getContext, [])),
        local(l_intent, send(scall('JcCommandUriAction', jm_getInstance, []), jm_getIntent, [l_command])),
        local(l_integer, send(scall('JcResourceUtil', jm_getInstance, []), jm_getResourceId, [l_resource])),
        local(l_FLAG_IMMUTABLE, bin(i, shl, 1, 26)),
        local(l_SDK_VERSION, send(scall('JcAndroidInfoFactory', jm_getInstance, []), jm_getVersion, [])),
        local(l_pendingIntent, scall('JcPendingIntent', jm_getActivity, [l_context, 0, l_intent, cond(cmp(gt, l_SDK_VERSION, 22), l_FLAG_IMMUTABLE, 0)])),
        if(eq(fld(this, f_notificationBuilder), null), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_NOT_IMPLEMENTED)])),
            ret], []),
        do(send(fld(this, f_notificationBuilder), jm_build, [l_context, l_command, l_message, l_integer, l_pendingIntent]))]).

