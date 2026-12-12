% Generated Code Do Not Modify

jclass('JcContextConfigurationInterfaceFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.business.context.configuration', class).

jmethod('JcContextConfigurationInterfaceFactory', s, jclinit, [],
    [nop,
        set(sf('JcContextConfigurationInterfaceFactory', 'instance'), new('JcContextConfigurationInterfaceFactory', []))]).

    
jmethod('JcContextConfigurationInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcContextConfigurationInterfaceFactory', 'instance'))]).

    
jmethod('JcContextConfigurationInterfaceFactory', s, jnew, [],
    [ret(alloc('JcContextConfigurationInterfaceFactory', jinit_JcContextConfigurationInterfaceFactory, [], false))]).

jmethod('JcContextConfigurationInterfaceFactory', i, jinit_JcContextConfigurationInterfaceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcContextConfigurationInterfaceFactory', i, jm_getInstance, [l_document],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2], [['L:JcDocument'], ['T']], [l_document]))]).

jmethod('JcContextConfigurationInterfaceFactory', i, jm_getInstance__1, [l_document],
    [nop,
        local(l_contextConfigurationData, scall('JcContextConfigurationData', jm_getInstance, [])),
        local(l_contextConfigurationNode, scall('JcDomSearchHelper', jm_getNode, [fld(l_contextConfigurationData, f_NAME), send(l_document, jm_getChildNodes, [])])),
        ret(send(new('JcContextConfigurationView', [l_contextConfigurationNode]), jm_getContextConfigurationInterface, []))]).

    
jmethod('JcContextConfigurationInterfaceFactory', i, jm_getInstance__2, [l_contextName],
    [nop,
        local(l_abPath, scall('JcContextConfigurationPathUtil', jm_getAbPath, [l_contextName])),
        local(l_contextConfigurationData, scall('JcContextConfigurationData', jm_getInstance, [])),
        local(l_documentString, send(new('JcCryptFileReader', [fld(l_contextConfigurationData, f_UNCRYPTED_EXTENSION), fld(l_contextConfigurationData, f_ENCRYPTED_EXTENSION)]), jm_get, [l_abPath])),
        local(l_document, scall('JcDomDocumentHelper', jm_create, [l_documentString])),
        ret(send(this, jm_getInstance, [l_document]))]).

