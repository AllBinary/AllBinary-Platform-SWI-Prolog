% Generated Code Do Not Modify

jclass('JcUserConfigurationInterfaceFactory', 'JObject', [], [], ['configurationName' = null], 'org.allbinary.business.user.modules.configuration', class).

jmethod('JcUserConfigurationInterfaceFactory', s, jclinit, [],
    [nop,
        set(sf('JcUserConfigurationInterfaceFactory', 'configurationName'), "DefaultUserConfiguration")]).

    
jmethod('JcUserConfigurationInterfaceFactory', s, jnew, [],
    [ret(alloc('JcUserConfigurationInterfaceFactory', jinit_JcUserConfigurationInterfaceFactory, [], false))]).

jmethod('JcUserConfigurationInterfaceFactory', i, jinit_JcUserConfigurationInterfaceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcUserConfigurationInterfaceFactory', s, jm_getInstance, [l_document],
    [ret(overload(static('JcUserConfigurationInterfaceFactory'), [jm_getInstance__1, jm_getInstance__2], [['L:JcDocument'], ['L:JcUserRole']], [l_document]))]).

jmethod('JcUserConfigurationInterfaceFactory', s, jm_getInstance__1, [l_document],
    [nop,
        local(l_configurationNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcUserConfigurationData', 'NAME'), send(l_document, jm_getChildNodes, [])])),
        ret(send(new('JcUserConfigurationView', [l_configurationNode]), jm_getUserConfigurationInterface, []))]).

    
jmethod('JcUserConfigurationInterfaceFactory', s, jm_getInstance__2, [l_userRole],
    [nop,
        local(l_abPath, new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_USERCONFIGURATIONPATH))), cat(str(cat(str(cat(str(sf('JcUserConfigurationInterfaceFactory', 'configurationName')), str(send(l_userRole, jm_toString, [])))), str(fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)))), str(sf('JcUserConfigurationData', 'UNCRYPTED_EXTENSION')))])),
        local(l_documentString, send(new('JcCryptFileReader', [sf('JcUserConfigurationData', 'UNCRYPTED_EXTENSION'), sf('JcUserConfigurationData', 'ENCRYPTED_EXTENSION')]), jm_get, [l_abPath])),
        local(l_document, scall('JcDomDocumentHelper', jm_create, [l_documentString])),
        ret(scall('JcUserConfigurationInterfaceFactory', jm_getInstance, [l_document]))]).

    
jmethod('JcUserConfigurationInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(new('JcUserConfiguration', []))]).

