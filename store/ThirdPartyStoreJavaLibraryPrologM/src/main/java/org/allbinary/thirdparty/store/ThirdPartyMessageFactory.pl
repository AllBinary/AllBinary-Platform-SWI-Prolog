% Generated Code Do Not Modify

jclass('JcThirdPartyMessageFactory', 'JObject', [], [f_AUTHORIZED = null, f_NOT_AUTHORIZED = null, f_LINKAGE_ERROR = null], ['instance' = null], 'org.allbinary.thirdparty.store', class).

jmethod('JcThirdPartyMessageFactory', s, jclinit, [],
    [nop,
        set(sf('JcThirdPartyMessageFactory', 'instance'), new('JcThirdPartyMessageFactory', []))]).

jmethod('JcThirdPartyMessageFactory', s, jnew, [],
    [ret(alloc('JcThirdPartyMessageFactory', jinit_JcThirdPartyMessageFactory, [], false))]).

jmethod('JcThirdPartyMessageFactory', i, jinit_JcThirdPartyMessageFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_AUTHORIZED), "Authorized"),
        set(fld(this, f_NOT_AUTHORIZED), "Not Authorized"),
        set(fld(this, f_LINKAGE_ERROR), "Linkage Error")]).

    
jmethod('JcThirdPartyMessageFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcThirdPartyMessageFactory', 'instance'))]).

