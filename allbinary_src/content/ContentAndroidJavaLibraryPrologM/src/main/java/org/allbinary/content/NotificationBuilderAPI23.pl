% Generated Code Do Not Modify

jclass('JcNotificationBuilderAPI23', 'JcNotificationBuilder', [], [], [], 'org.allbinary.content', class).

jmethod('JcNotificationBuilderAPI23', s, jclinit, [],
    [nop,
        do(scall('JcNotificationBuilder', jclinit, []))]).

jmethod('JcNotificationBuilderAPI23', s, jnew, [],
    [ret(alloc('JcNotificationBuilderAPI23', jinit_JcNotificationBuilderAPI23, [], false))]).

jmethod('JcNotificationBuilderAPI23', i, jinit_JcNotificationBuilderAPI23, [],
    [do(nv(this, 'JcNotificationBuilder', jinit_JcNotificationBuilder, []))]).

    
jmethod('JcNotificationBuilderAPI23', i, jm_build, [l_context, l_command, l_message, l_integer, l_pendingIntent],
    [nop,
        if(any([and(ne(l_command, null), not(inst(l_command, 'JcCommand'))), and(ne(l_integer, null), not(inst(l_integer, 'JcInteger')))]), [ret(sup(this, 'JcNotificationBuilder', jm_build, [l_context, l_command, l_message, l_integer, l_pendingIntent]))], []),
        local(l_notification, send(send(send(send(send(send(send(new('JcBuilder', [l_context]), jm_setSmallIcon, [send(l_integer, jm_intValue, [])]), jm_setTicker, [l_message]), jm_setWhen, [rt(currentTimeMillis, [])]), jm_setContentTitle, [send(l_command, jm_getLabel, [])]), jm_setContentText, [l_message]), jm_setContentIntent, [l_pendingIntent]), jm_build, [])),
        ret(l_notification)]).

