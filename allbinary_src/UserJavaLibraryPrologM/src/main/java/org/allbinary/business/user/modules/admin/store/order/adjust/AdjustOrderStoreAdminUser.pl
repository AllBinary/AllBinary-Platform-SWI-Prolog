% Generated Code Do Not Modify

jclass('JcAdjustOrderStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store.order.adjust', class).

jmethod('JcAdjustOrderStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcAdjustOrderStoreAdminUser', s, jnew, [],
    [ret(alloc('JcAdjustOrderStoreAdminUser', jinit_JcAdjustOrderStoreAdminUser, [], false))]).

jmethod('JcAdjustOrderStoreAdminUser', i, jinit_JcAdjustOrderStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcAdjustOrderStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcAdjustOrderStoreAdminUser', jinit_JcAdjustOrderStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcAdjustOrderStoreAdminUser', i, jinit_JcAdjustOrderStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcAdjustOrderStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcAdjustOrderStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

