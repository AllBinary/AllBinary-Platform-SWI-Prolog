% Generated Code Do Not Modify

jclass('JcReviewOrderStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store.order.review', class).

jmethod('JcReviewOrderStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcReviewOrderStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcReviewOrderStoreAdminUserFactory', jinit_JcReviewOrderStoreAdminUserFactory, [], false))]).

jmethod('JcReviewOrderStoreAdminUserFactory', i, jinit_JcReviewOrderStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcReviewOrderStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcReviewOrderStoreAdminUser', []))]).

    
jmethod('JcReviewOrderStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcReviewOrderStoreAdminUser', [l_hashMap]))]).

