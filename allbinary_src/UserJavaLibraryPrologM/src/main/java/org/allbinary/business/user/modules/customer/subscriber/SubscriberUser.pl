% Generated Code Do Not Modify

jclass('JcSubscriberUser', 'JcUser', [], [f_subscription = null], [], 'org.allbinary.business.user.modules.customer.subscriber', class).

jmethod('JcSubscriberUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcSubscriberUser', s, jnew, [],
    [ret(alloc('JcSubscriberUser', jinit_JcSubscriberUser, [], false))]).

jmethod('JcSubscriberUser', i, jinit_JcSubscriberUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [])),
        set(fld(this, f_subscription), new('JcSubscription', []))]).

    
jmethod('JcSubscriberUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcSubscriberUser', jinit_JcSubscriberUser, [l_userHashMap], false))]).

jmethod('JcSubscriberUser', i, jinit_JcSubscriberUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap])),
        set(fld(this, f_subscription), new('JcSubscription', []))]).

    
jmethod('JcSubscriberUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcSubscriberUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

    
jmethod('JcSubscriberUser', i, jm_isSessionValid, [],
    [nop,
        ret(send(fld(this, f_subscription), jm_isSubscribed, []))]).

