% Generated Code Do Not Modify

jclass('JcProductStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store.product', class).

jmethod('JcProductStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcProductStoreAdminUser', s, jnew, [],
    [ret(alloc('JcProductStoreAdminUser', jinit_JcProductStoreAdminUser, [], false))]).

jmethod('JcProductStoreAdminUser', i, jinit_JcProductStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcProductStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcProductStoreAdminUser', jinit_JcProductStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcProductStoreAdminUser', i, jinit_JcProductStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcProductStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcProductStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

