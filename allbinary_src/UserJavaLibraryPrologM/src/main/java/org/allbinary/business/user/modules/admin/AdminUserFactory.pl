% Generated Code Do Not Modify

jclass('JcAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin', class).

jmethod('JcAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcAdminUserFactory', s, jnew, [],
    [ret(alloc('JcAdminUserFactory', jinit_JcAdminUserFactory, [], false))]).

jmethod('JcAdminUserFactory', i, jinit_JcAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcAdminUser', []))]).

    
jmethod('JcAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcAdminUser', [l_hashMap]))]).

