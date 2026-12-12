% Generated Code Do Not Modify

jclass('JcReviewOrderStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store.order.review', class).

jmethod('JcReviewOrderStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcReviewOrderStoreAdminUser', s, jnew, [],
    [ret(alloc('JcReviewOrderStoreAdminUser', jinit_JcReviewOrderStoreAdminUser, [], false))]).

jmethod('JcReviewOrderStoreAdminUser', i, jinit_JcReviewOrderStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcReviewOrderStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcReviewOrderStoreAdminUser', jinit_JcReviewOrderStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcReviewOrderStoreAdminUser', i, jinit_JcReviewOrderStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcReviewOrderStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcReviewOrderStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

