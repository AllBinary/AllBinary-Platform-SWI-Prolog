% Generated Code Do Not Modify

jclass('JcThirdPartyStore', 'JObject', [], [f_authorized = false, f_name = null], [], 'org.allbinary.thirdparty.store', class).

jmethod('JcThirdPartyStore', s, jclinit, [],
    [nop]).

    
jmethod('JcThirdPartyStore', s, jnew, [l_name],
    [ret(alloc('JcThirdPartyStore', jinit_JcThirdPartyStore, [l_name], false))]).

jmethod('JcThirdPartyStore', i, jinit_JcThirdPartyStore, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcThirdPartyStore', i, jm_authorize, [l_clientInformationInterface],
    [nop]).

    
jmethod('JcThirdPartyStore', i, jm_isAuthorized, [],
    [nop,
        ret(fld(this, f_authorized))]).

    
jmethod('JcThirdPartyStore', i, jm_setAuthorized, [l_authorized],
    [nop,
        set(fld(this, f_authorized), l_authorized)]).

    
jmethod('JcThirdPartyStore', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

