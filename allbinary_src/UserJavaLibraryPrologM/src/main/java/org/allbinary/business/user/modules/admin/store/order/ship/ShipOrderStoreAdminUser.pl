% Generated Code Do Not Modify

jclass('JcShipOrderStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store.order.ship', class).

jmethod('JcShipOrderStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcShipOrderStoreAdminUser', s, jnew, [],
    [ret(alloc('JcShipOrderStoreAdminUser', jinit_JcShipOrderStoreAdminUser, [], false))]).

jmethod('JcShipOrderStoreAdminUser', i, jinit_JcShipOrderStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcShipOrderStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcShipOrderStoreAdminUser', jinit_JcShipOrderStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcShipOrderStoreAdminUser', i, jinit_JcShipOrderStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcShipOrderStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcShipOrderStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

