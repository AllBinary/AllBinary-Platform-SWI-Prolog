% Generated Code Do Not Modify

jclass('JcWebStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store.web', class).

jmethod('JcWebStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcWebStoreAdminUser', s, jnew, [],
    [ret(alloc('JcWebStoreAdminUser', jinit_JcWebStoreAdminUser, [], false))]).

jmethod('JcWebStoreAdminUser', i, jinit_JcWebStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcWebStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcWebStoreAdminUser', jinit_JcWebStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcWebStoreAdminUser', i, jinit_JcWebStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcWebStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcWebStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

