% Generated Code Do Not Modify

jclass('JcWholesaleUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.customer.wholesale', class).

jmethod('JcWholesaleUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcWholesaleUser', s, jnew, [],
    [ret(alloc('JcWholesaleUser', jinit_JcWholesaleUser, [], false))]).

jmethod('JcWholesaleUser', i, jinit_JcWholesaleUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcWholesaleUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcWholesaleUser', jinit_JcWholesaleUser, [l_userHashMap], false))]).

jmethod('JcWholesaleUser', i, jinit_JcWholesaleUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcWholesaleUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcWholesaleUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

