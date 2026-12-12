% Generated Code Do Not Modify

jclass('JcWholesaleUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.customer.wholesale', class).

jmethod('JcWholesaleUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcWholesaleUserFactory', s, jnew, [],
    [ret(alloc('JcWholesaleUserFactory', jinit_JcWholesaleUserFactory, [], false))]).

jmethod('JcWholesaleUserFactory', i, jinit_JcWholesaleUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcWholesaleUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcWholesaleUser', []))]).

    
jmethod('JcWholesaleUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcWholesaleUser', [l_hashMap]))]).

