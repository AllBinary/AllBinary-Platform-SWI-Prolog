% Generated Code Do Not Modify

jclass('JcAllBinaryAndroidGameInitializationUtil', 'JObject', [], [], [], 'org.allbinary', class).

jmethod('JcAllBinaryAndroidGameInitializationUtil', s, jclinit, [],
    [nop]).

jmethod('JcAllBinaryAndroidGameInitializationUtil', s, jnew, [],
    [ret(alloc('JcAllBinaryAndroidGameInitializationUtil', jinit_JcAllBinaryAndroidGameInitializationUtil, [], false))]).

jmethod('JcAllBinaryAndroidGameInitializationUtil', i, jinit_JcAllBinaryAndroidGameInitializationUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAllBinaryAndroidGameInitializationUtil', s, jm_init, [],
    [nop,
        local(l_resourceUtil, scall('JcResourceUtil', jm_getInstance, [])),
        local(l_androidResources, scall('JcAndroidResources', jm_getInstance, [])),
        local(l_licenseInitInfoUtil, scall('JcLicenseInitInfoUtil', jm_getInstance, [])),
        do(send(l_resourceUtil, jm_addResource, [fld(l_licenseInitInfoUtil, f_INITFILENAME), fld(fld(l_androidResources, f_raw), f_licenseinitdata)])),
        do(send(l_resourceUtil, jm_addResource, [fld(scall('JcPartnerIdentifierFileUtil', jm_getInstance, []), f_FILE_NAME), fld(fld(l_androidResources, f_raw), f_partner)])),
        do(send(l_resourceUtil, jm_addResource, [fld(l_licenseInitInfoUtil, f_ABOUT), fld(fld(l_androidResources, f_raw), f_about)]))]).

