% Generated Code Do Not Modify

jclass('JcCustomerStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store.customer', class).

jmethod('JcCustomerStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCustomerStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcCustomerStoreAdminUserFactory', jinit_JcCustomerStoreAdminUserFactory, [], false))]).

jmethod('JcCustomerStoreAdminUserFactory', i, jinit_JcCustomerStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCustomerStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcCustomerStoreAdminUser', []))]).

    
jmethod('JcCustomerStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcCustomerStoreAdminUser', [l_hashMap]))]).

