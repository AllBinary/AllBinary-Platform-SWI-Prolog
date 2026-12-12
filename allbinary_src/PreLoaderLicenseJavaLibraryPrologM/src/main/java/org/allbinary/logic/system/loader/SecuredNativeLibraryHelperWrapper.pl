% Generated Code Do Not Modify

jclass('JcSecuredNativeLibraryHelperWrapper', 'JcNativeLibraryHelperWrapper', [], [f_securedNativeLibraryInterface = null], [], 'org.allbinary.logic.system.loader', class).

jmethod('JcSecuredNativeLibraryHelperWrapper', s, jclinit, [],
    [nop,
        do(scall('JcNativeLibraryHelperWrapper', jclinit, []))]).

    
jmethod('JcSecuredNativeLibraryHelperWrapper', s, jnew, [l_securedNativeLibraryInterface],
    [ret(alloc('JcSecuredNativeLibraryHelperWrapper', jinit_JcSecuredNativeLibraryHelperWrapper, [l_securedNativeLibraryInterface], false))]).

jmethod('JcSecuredNativeLibraryHelperWrapper', i, jinit_JcSecuredNativeLibraryHelperWrapper, [l_securedNativeLibraryInterface],
    [nop,
        do(nv(this, 'JcNativeLibraryHelperWrapper', jinit_JcNativeLibraryHelperWrapper, [send(l_securedNativeLibraryInterface, jm_getLibraryName, [])])),
        set(fld(this, f_securedNativeLibraryInterface), l_securedNativeLibraryInterface)]).

    
jmethod('JcSecuredNativeLibraryHelperWrapper', i, jm_unlock, [l_abeClientInformation],
    [nop,
        ret(send(fld(this, f_securedNativeLibraryInterface), jm_unlock, [send(scall('JcAbKeys', jm_getInstance, []), jm_getKey, [l_abeClientInformation, send(fld(this, f_securedNativeLibraryInterface), jm_getName, [])])]))]).

