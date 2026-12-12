% Generated Code Do Not Modify

jclass('JcWebStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store.web', class).

jmethod('JcWebStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcWebStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcWebStoreAdminUserFactory', jinit_JcWebStoreAdminUserFactory, [], false))]).

jmethod('JcWebStoreAdminUserFactory', i, jinit_JcWebStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcWebStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcWebStoreAdminUser', []))]).

    
jmethod('JcWebStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcWebStoreAdminUser', [l_hashMap]))]).

