% Generated Code Do Not Modify

jclass('JcAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin', class).

jmethod('JcAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcAdminUser', s, jnew, [],
    [ret(alloc('JcAdminUser', jinit_JcAdminUser, [], false))]).

jmethod('JcAdminUser', i, jinit_JcAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcAdminUser', jinit_JcAdminUser, [l_userHashMap], false))]).

jmethod('JcAdminUser', i, jinit_JcAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

