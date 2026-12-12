% Generated Code Do Not Modify

jclass('JcPaymentStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store.payment', class).

jmethod('JcPaymentStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcPaymentStoreAdminUser', s, jnew, [],
    [ret(alloc('JcPaymentStoreAdminUser', jinit_JcPaymentStoreAdminUser, [], false))]).

jmethod('JcPaymentStoreAdminUser', i, jinit_JcPaymentStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcPaymentStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcPaymentStoreAdminUser', jinit_JcPaymentStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcPaymentStoreAdminUser', i, jinit_JcPaymentStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcPaymentStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcPaymentStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

