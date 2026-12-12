% Generated Code Do Not Modify

jclass('JcStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store', class).

jmethod('JcStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcStoreAdminUserFactory', jinit_JcStoreAdminUserFactory, [], false))]).

jmethod('JcStoreAdminUserFactory', i, jinit_JcStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcStoreAdminUser', []))]).

    
jmethod('JcStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcStoreAdminUser', [l_hashMap]))]).

