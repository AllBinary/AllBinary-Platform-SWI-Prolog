% Generated Code Do Not Modify

jclass('JcAdjustOrderStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store.order.adjust', class).

jmethod('JcAdjustOrderStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcAdjustOrderStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcAdjustOrderStoreAdminUserFactory', jinit_JcAdjustOrderStoreAdminUserFactory, [], false))]).

jmethod('JcAdjustOrderStoreAdminUserFactory', i, jinit_JcAdjustOrderStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdjustOrderStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcAdjustOrderStoreAdminUser', []))]).

    
jmethod('JcAdjustOrderStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcAdjustOrderStoreAdminUser', [l_hashMap]))]).

