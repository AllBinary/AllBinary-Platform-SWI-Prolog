% Generated Code Do Not Modify

jclass('JcInputAutomationConfiguration', 'JObject', [], [f_logUtil = null, f_installed = false, f_inputAutomationModuleConfigurationList = null], ['FILENAME' = null], 'org.allbinary.input.automation.configuration', class).

jmethod('JcInputAutomationConfiguration', s, jclinit, [],
    [nop,
        set(sf('JcInputAutomationConfiguration', 'FILENAME'), "InputAutomationConfig.xml")]).

    
jmethod('JcInputAutomationConfiguration', s, jnew, [],
    [ret(alloc('JcInputAutomationConfiguration', jinit_JcInputAutomationConfiguration, [], false))]).

jmethod('JcInputAutomationConfiguration', i, jinit_JcInputAutomationConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcInputAutomationConfiguration', s, jm_getFile, [],
    [nop,
        ret(new('JcFile', [sf('JcInputAutomationConfiguration', 'FILENAME')]))]).

    
jmethod('JcInputAutomationConfiguration', i, jm_isInstalled, [],
    [nop,
        ret(fld(this, f_installed))]).

    
jmethod('JcInputAutomationConfiguration', i, jm_setInstalled, [l_installed],
    [nop,
        set(fld(this, f_installed), l_installed),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Installed: "), str(l_installed)), this, "setIntalled"]))]).

    
jmethod('JcInputAutomationConfiguration', i, jm_getInputAutomationModuleConfigurationList, [],
    [nop,
        ret(fld(this, f_inputAutomationModuleConfigurationList))]).

    
jmethod('JcInputAutomationConfiguration', i, jm_save, [],
    [nop,
        local(l_document, scall('JcDomDocumentHelper', jm_create, [])),
        local(l_file, new('JcFile', [sf('JcInputAutomationConfiguration', 'FILENAME')])),
        do(send(scall('JcFileUtil', jm_getInstance, []), jm_copy, [new('JcAbPath', [send(l_file, jm_getAbsolutePath, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]), new('JcAbPath', [cat(str(send(l_file, jm_getAbsolutePath, [])), str(".bak.xml")), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])])),
        local(l_jaxbContext, scall('JcJAXBContext', jm_newInstance, [cls('JcInputAutomationConfiguration')])),
        local(l_marshaller, send(l_jaxbContext, jm_createMarshaller, [])),
        do(send(l_marshaller, jm_setProperty, [sf('JcMarshaller', 'JAXB_FORMATTED_OUTPUT'), true])),
        do(send(l_marshaller, jm_marshal, [this, l_document])),
        do(scall('JcDomDocumentFileHelper', jm_save, [scall('JcFileWrapperUtil', jm_wrapFile, [l_file]), l_document]))]).

