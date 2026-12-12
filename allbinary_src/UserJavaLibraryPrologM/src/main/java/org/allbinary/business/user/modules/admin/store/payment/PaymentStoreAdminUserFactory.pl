% Generated Code Do Not Modify

jclass('JcPaymentStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store.payment', class).

jmethod('JcPaymentStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcPaymentStoreAdminUserFactory', jinit_JcPaymentStoreAdminUserFactory, [], false))]).

jmethod('JcPaymentStoreAdminUserFactory', i, jinit_JcPaymentStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPaymentStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcPaymentStoreAdminUser', []))]).

    
jmethod('JcPaymentStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcPaymentStoreAdminUser', [l_hashMap]))]).

