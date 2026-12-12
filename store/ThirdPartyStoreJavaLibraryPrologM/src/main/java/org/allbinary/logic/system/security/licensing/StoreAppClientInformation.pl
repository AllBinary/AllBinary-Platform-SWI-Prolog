% Generated Code Do Not Modify

jclass('JcStoreAppClientInformation', 'JcAbeClientInformation', ['JcLongArrayIdentifierInterface'], [f_longArrayIdentifier = null], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcStoreAppClientInformation', s, jclinit, [],
    [nop,
        do(scall('JcAbeClientInformation', jclinit, []))]).

    
jmethod('JcStoreAppClientInformation', s, jnew, [l_name, l_version, l_specialName, l_shortName, l_longArrayIdentifier],
    [ret(alloc('JcStoreAppClientInformation', jinit_JcStoreAppClientInformation, [l_name, l_version, l_specialName, l_shortName, l_longArrayIdentifier], false))]).

jmethod('JcStoreAppClientInformation', i, jinit_JcStoreAppClientInformation, [l_name, l_version, l_specialName, l_shortName, l_longArrayIdentifier],
    [nop,
        do(nv(this, 'JcAbeClientInformation', jinit_JcAbeClientInformation, [l_name, l_version, l_specialName, l_shortName])),
        set(fld(this, f_longArrayIdentifier), l_longArrayIdentifier)]).

    
jmethod('JcStoreAppClientInformation', i, jm_getLongArrayIdentifier, [],
    [nop,
        ret(fld(this, f_longArrayIdentifier))]).

