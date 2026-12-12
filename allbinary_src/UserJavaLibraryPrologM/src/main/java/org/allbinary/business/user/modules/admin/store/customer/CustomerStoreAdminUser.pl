% Generated Code Do Not Modify

jclass('JcCustomerStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store.customer', class).

jmethod('JcCustomerStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcCustomerStoreAdminUser', s, jnew, [],
    [ret(alloc('JcCustomerStoreAdminUser', jinit_JcCustomerStoreAdminUser, [], false))]).

jmethod('JcCustomerStoreAdminUser', i, jinit_JcCustomerStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcCustomerStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcCustomerStoreAdminUser', jinit_JcCustomerStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcCustomerStoreAdminUser', i, jinit_JcCustomerStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcCustomerStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcCustomerStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

