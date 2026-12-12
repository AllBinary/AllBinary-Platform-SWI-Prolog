% Generated Code Do Not Modify

jclass('JcSubscription', 'JObject', [], [], [], 'org.allbinary.business.user.subscription', class).

jmethod('JcSubscription', s, jclinit, [],
    [nop]).

    
jmethod('JcSubscription', s, jnew, [],
    [ret(alloc('JcSubscription', jinit_JcSubscription, [], false))]).

jmethod('JcSubscription', i, jinit_JcSubscription, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSubscription', i, jm_isSubscribed, [],
    [nop,
        ret(true)]).

