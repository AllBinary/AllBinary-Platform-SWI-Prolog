% Generated Code Do Not Modify

jclass('JcOrderStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store.order', class).

jmethod('JcOrderStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcOrderStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcOrderStoreAdminUserFactory', jinit_JcOrderStoreAdminUserFactory, [], false))]).

jmethod('JcOrderStoreAdminUserFactory', i, jinit_JcOrderStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOrderStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcOrderStoreAdminUser', []))]).

    
jmethod('JcOrderStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcOrderStoreAdminUser', [l_hashMap]))]).

