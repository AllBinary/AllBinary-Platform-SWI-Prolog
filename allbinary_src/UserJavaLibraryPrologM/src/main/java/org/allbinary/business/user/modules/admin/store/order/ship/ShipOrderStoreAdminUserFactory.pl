% Generated Code Do Not Modify

jclass('JcShipOrderStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store.order.ship', class).

jmethod('JcShipOrderStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcShipOrderStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcShipOrderStoreAdminUserFactory', jinit_JcShipOrderStoreAdminUserFactory, [], false))]).

jmethod('JcShipOrderStoreAdminUserFactory', i, jinit_JcShipOrderStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcShipOrderStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcShipOrderStoreAdminUser', []))]).

    
jmethod('JcShipOrderStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcShipOrderStoreAdminUser', [l_hashMap]))]).

