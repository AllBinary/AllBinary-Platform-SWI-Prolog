% Generated Code Do Not Modify

jclass('JcProductStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store.product', class).

jmethod('JcProductStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcProductStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcProductStoreAdminUserFactory', jinit_JcProductStoreAdminUserFactory, [], false))]).

jmethod('JcProductStoreAdminUserFactory', i, jinit_JcProductStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcProductStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcProductStoreAdminUser', []))]).

    
jmethod('JcProductStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcProductStoreAdminUser', [l_hashMap]))]).

