% Generated Code Do Not Modify

jclass('JcAdminConfiguration', 'JObject', ['JcAdminConfigurationInterface'], [f_logUtil = null, f_commonStrings = null, f_contextConfigurationInterface = null], [], 'org.allbinary.business.user.modules.admin.configuration', class).

jmethod('JcAdminConfiguration', s, jclinit, [],
    [nop]).

    
jmethod('JcAdminConfiguration', s, jnew, [],
    [ret(alloc('JcAdminConfiguration', jinit_JcAdminConfiguration, [], false))]).

jmethod('JcAdminConfiguration', i, jinit_JcAdminConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_contextConfigurationInterface), send(scall('JcContextConfigurationInterfaceFactory', jm_getInstance, []), jm_getInstance, [sf('JcAdminConfigurationData', 'CONTEXTNAME')]))]).

    
jmethod('JcAdminConfiguration', s, jnew, [l_request],
    [ret(alloc('JcAdminConfiguration', jinit_JcAdminConfiguration, [l_request], false))]).

jmethod('JcAdminConfiguration', i, jinit_JcAdminConfiguration, [l_request],
    [ret(overload(this, [jinit_JcAdminConfiguration__1, jinit_JcAdminConfiguration__2], [['L:JcHttpServletRequest'], ['L:JcHashMap']], [l_request]))]).

jmethod('JcAdminConfiguration', i, jinit_JcAdminConfiguration__1, [l_request],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_getFormData, [send(new('JcRequestParams', [l_request]), jm_toHashMap, [])]))]).

    
jmethod('JcAdminConfiguration', i, jinit_JcAdminConfiguration__2, [l_storeHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(this, jm_getFormData, [l_storeHashMap]))]).

    
jmethod('JcAdminConfiguration', i, jm_getFormData, [l_storeHashMap],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getFormData"])),
        do(send(this, jm_setContextConfigurationInterface, [new('JcContextConfiguration', [l_storeHashMap])]))]).

    
jmethod('JcAdminConfiguration', i, jm_write, [],
    [nop,
        local(l_contextConfigurationDomDocumentMapping, new('JcContextConfigurationDomDocumentMapping', [send(this, jm_getContextConfigurationInterface, [])])),
        local(l_cryptFileWriter, new('JcCryptFileWriter', [fld(scall('JcContextConfigurationData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcContextConfigurationData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)])),
        do(send(l_cryptFileWriter, jm_write, [scall('JcContextConfigurationPathUtil', jm_getAbPath, [sf('JcAdminConfigurationData', 'CONTEXTNAME')]), send(l_contextConfigurationDomDocumentMapping, jm_toXmlDoc, [])]))]).

    
jmethod('JcAdminConfiguration', i, jm_getContextConfigurationInterface, [],
    [nop,
        ret(fld(this, f_contextConfigurationInterface))]).

    
jmethod('JcAdminConfiguration', i, jm_setContextConfigurationInterface, [l_contextConfigurationInterface],
    [nop,
        set(fld(this, f_contextConfigurationInterface), l_contextConfigurationInterface)]).

