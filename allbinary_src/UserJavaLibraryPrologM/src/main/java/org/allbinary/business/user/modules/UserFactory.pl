% Generated Code Do Not Modify

jclass('JcUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules', class).

jmethod('JcUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcUserFactory', s, jnew, [],
    [ret(alloc('JcUserFactory', jinit_JcUserFactory, [], false))]).

jmethod('JcUserFactory', i, jinit_JcUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcUser', [l_hashMap]))]).

