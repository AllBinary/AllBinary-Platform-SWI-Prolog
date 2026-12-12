% Generated Code Do Not Modify

jclass('JcThirdPartyStoreFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.thirdparty.store', class).

jmethod('JcThirdPartyStoreFactory', s, jclinit, [],
    [nop,
        set(sf('JcThirdPartyStoreFactory', 'instance'), new('JcNoThirdPartyStore', []))]).

    
jmethod('JcThirdPartyStoreFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcThirdPartyStoreFactory', 'instance'))]).

    
jmethod('JcThirdPartyStoreFactory', s, jnew, [],
    [ret(alloc('JcThirdPartyStoreFactory', jinit_JcThirdPartyStoreFactory, [], false))]).

jmethod('JcThirdPartyStoreFactory', i, jinit_JcThirdPartyStoreFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

