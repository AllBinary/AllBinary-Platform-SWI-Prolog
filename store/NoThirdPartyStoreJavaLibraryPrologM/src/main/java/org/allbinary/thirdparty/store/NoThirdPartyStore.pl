% Generated Code Do Not Modify

jclass('JcNoThirdPartyStore', 'JcThirdPartyStore', [], [], [], 'org.allbinary.thirdparty.store', class).

jmethod('JcNoThirdPartyStore', s, jclinit, [],
    [nop,
        do(scall('JcThirdPartyStore', jclinit, []))]).

    
jmethod('JcNoThirdPartyStore', s, jnew, [],
    [ret(alloc('JcNoThirdPartyStore', jinit_JcNoThirdPartyStore, [], false))]).

jmethod('JcNoThirdPartyStore', i, jinit_JcNoThirdPartyStore, [],
    [nop,
        do(nv(this, 'JcThirdPartyStore', jinit_JcThirdPartyStore, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcNoThirdPartyStore', i, jm_authorize, [l_clientInformationInterface],
    [nop,
        do(send(this, jm_setAuthorized, [true]))]).

