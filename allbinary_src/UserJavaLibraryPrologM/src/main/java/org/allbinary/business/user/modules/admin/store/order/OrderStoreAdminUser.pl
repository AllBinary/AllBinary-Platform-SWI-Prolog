% Generated Code Do Not Modify

jclass('JcOrderStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store.order', class).

jmethod('JcOrderStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcOrderStoreAdminUser', s, jnew, [],
    [ret(alloc('JcOrderStoreAdminUser', jinit_JcOrderStoreAdminUser, [], false))]).

jmethod('JcOrderStoreAdminUser', i, jinit_JcOrderStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcOrderStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcOrderStoreAdminUser', jinit_JcOrderStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcOrderStoreAdminUser', i, jinit_JcOrderStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcOrderStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcOrderStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

