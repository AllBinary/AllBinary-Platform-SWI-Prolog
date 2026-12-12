% Generated Code Do Not Modify

jclass('JcAffiliateUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.customer.affiliate', class).

jmethod('JcAffiliateUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcAffiliateUserFactory', s, jnew, [],
    [ret(alloc('JcAffiliateUserFactory', jinit_JcAffiliateUserFactory, [], false))]).

jmethod('JcAffiliateUserFactory', i, jinit_JcAffiliateUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAffiliateUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcAffiliateUser', []))]).

    
jmethod('JcAffiliateUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcAffiliateUser', [l_hashMap]))]).

