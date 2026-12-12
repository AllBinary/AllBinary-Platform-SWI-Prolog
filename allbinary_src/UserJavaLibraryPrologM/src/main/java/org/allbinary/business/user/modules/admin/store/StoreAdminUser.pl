% Generated Code Do Not Modify

jclass('JcStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store', class).

jmethod('JcStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcStoreAdminUser', s, jnew, [],
    [ret(alloc('JcStoreAdminUser', jinit_JcStoreAdminUser, [], false))]).

jmethod('JcStoreAdminUser', i, jinit_JcStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcStoreAdminUser', jinit_JcStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcStoreAdminUser', i, jinit_JcStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

