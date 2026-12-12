% Generated Code Do Not Modify

jclass('JcNotificationBuilder', 'JObject', [], [], ['NULL_NOTIFICATION_BUILDER' = null], 'org.allbinary.content', class).

jmethod('JcNotificationBuilder', s, jclinit, [],
    [nop,
        set(sf('JcNotificationBuilder', 'NULL_NOTIFICATION_BUILDER'), new('JcNotificationBuilder', []))]).

jmethod('JcNotificationBuilder', s, jnew, [],
    [ret(alloc('JcNotificationBuilder', jinit_JcNotificationBuilder, [], false))]).

jmethod('JcNotificationBuilder', i, jinit_JcNotificationBuilder, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNotificationBuilder', i, jm_build, [l_context, l_command, l_message, l_integer, l_pendingIntent],
    [nop,
        ret(sf('JcNullParcelable', 'NULL_PARCELABLE'))]).

