% Generated Code Do Not Modify

jclass('JcLicenseInterfaceSingleton', 'JObject', [], [], ['licenseInterface' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLicenseInterfaceSingleton', s, jclinit, [],
    [nop,
        set(sf('JcLicenseInterfaceSingleton', 'licenseInterface'), scall('JcAbeNoLicense', jm_getInstance, []))]).

jmethod('JcLicenseInterfaceSingleton', s, jnew, [],
    [ret(alloc('JcLicenseInterfaceSingleton', jinit_JcLicenseInterfaceSingleton, [], false))]).

jmethod('JcLicenseInterfaceSingleton', i, jinit_JcLicenseInterfaceSingleton, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLicenseInterfaceSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLicenseInterfaceSingleton', 'licenseInterface'))]).

    
jmethod('JcLicenseInterfaceSingleton', s, jm_init, [l_licenseInterface],
    [nop,
        if(ne(l_licenseInterface, null), [
            set(sf('JcLicenseInterfaceSingleton', 'licenseInterface'), l_licenseInterface)], [])]).

