% Generated Code Do Not Modify

jclass('JcLicenseInitInfoUtil', 'JObject', [], [f_INITFILENAME = null, f_ABOUT = null, f_PRIVACY_POLICY = null, f_OFFICIAL_ALLBINARY_SERVICES_SERVER = null], ['instance' = null], 'org.allbinary.business.init', class).

jmethod('JcLicenseInitInfoUtil', s, jclinit, [],
    [nop,
        set(sf('JcLicenseInitInfoUtil', 'instance'), new('JcLicenseInitInfoUtil', []))]).

    
jmethod('JcLicenseInitInfoUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLicenseInitInfoUtil', 'instance'))]).

    
jmethod('JcLicenseInitInfoUtil', i, jm_setFilePath, [l_filePath],
    [nop]).

    
jmethod('JcLicenseInitInfoUtil', s, jnew, [],
    [ret(alloc('JcLicenseInitInfoUtil', jinit_JcLicenseInitInfoUtil, [], false))]).

jmethod('JcLicenseInitInfoUtil', i, jinit_JcLicenseInitInfoUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_INITFILENAME), "licenseinitdata.dat"),
        set(fld(this, f_ABOUT), "about"),
        set(fld(this, f_PRIVACY_POLICY), "privacy_policy"),
        set(fld(this, f_OFFICIAL_ALLBINARY_SERVICES_SERVER), "https://services.allbinary.com/LicServ/serverssl.php")]).

    
jmethod('JcLicenseInitInfoUtil', i, jm_write, [l_initData],
    [nop]).

    
jmethod('JcLicenseInitInfoUtil', i, jm_read, [],
    [nop,
        ret(send(this, jm_readAgain, [0]))]).

    
jmethod('JcLicenseInitInfoUtil', i, jm_readAgain, [l_initializeCounter],
    [nop,
        local(l_licenseInitInfo, new('JcLicenseInitInfo', [])),
        do(send(l_licenseInitInfo, jm_clearServers, [])),
        do(send(l_licenseInitInfo, jm_addServer, [fld(this, f_OFFICIAL_ALLBINARY_SERVICES_SERVER)])),
        ret(l_licenseInitInfo)]).

