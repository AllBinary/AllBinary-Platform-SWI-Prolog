% Generated Code Do Not Modify

jclass('JcSubscriberUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.customer.subscriber', class).

jmethod('JcSubscriberUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcSubscriberUserFactory', s, jnew, [],
    [ret(alloc('JcSubscriberUserFactory', jinit_JcSubscriberUserFactory, [], false))]).

jmethod('JcSubscriberUserFactory', i, jinit_JcSubscriberUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSubscriberUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcSubscriberUser', []))]).

    
jmethod('JcSubscriberUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcSubscriberUser', [l_hashMap]))]).

