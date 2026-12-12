% Generated Code Do Not Modify

jclass('JcInputAutomationConfigurationFactory', 'JObject', [], [f_logUtil = null, f_inputAutomationConfiguration = null], ['instance' = null], 'org.allbinary.input.automation.configuration', class).

jmethod('JcInputAutomationConfigurationFactory', s, jclinit, [],
    [nop,
        set(sf('JcInputAutomationConfigurationFactory', 'instance'), new('JcInputAutomationConfigurationFactory', []))]).

    
jmethod('JcInputAutomationConfigurationFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInputAutomationConfigurationFactory', 'instance'))]).

    
jmethod('JcInputAutomationConfigurationFactory', s, jnew, [],
    [ret(alloc('JcInputAutomationConfigurationFactory', jinit_JcInputAutomationConfigurationFactory, [], false))]).

jmethod('JcInputAutomationConfigurationFactory', i, jinit_JcInputAutomationConfigurationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_inputAutomationConfiguration), null)]).

    
jmethod('JcInputAutomationConfigurationFactory', i, jm_init, [l_abeClientInformation],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_INPUT_AUTOMATION_CONFIGURATION, "InputAutomationConfiguration"),
        local(l_file, scall('JcInputAutomationConfiguration', jm_getFile, [])),
        if(send(l_file, jm_isFile, []), [
            do(send(l_logUtil, jm_putF, ["LoadingConfiguration", l_INPUT_AUTOMATION_CONFIGURATION, fld(l_commonStrings, f_INIT)])),
            local(l_jaxbContext, scall('JcJAXBContext', jm_newInstance, [cls('JcInputAutomationConfiguration')])),
            local(l_unmarshaller, send(l_jaxbContext, jm_createUnmarshaller, [])),
            local(l_root, send(l_unmarshaller, jm_unmarshal, [new('JcStreamSource', [new('JcFileInputStream', [l_file])]), cls('JcInputAutomationConfiguration')])),
            set(fld(this, f_inputAutomationConfiguration), send(l_root, jm_getValue, [])),
            local(l_inputAutomationModuleConfigurationList, send(fld(this, f_inputAutomationConfiguration), jm_getInputAutomationModuleConfigurationList, [])),
            do(send(l_logUtil, jm_putF, [cat(str(cat(str(cat(str("isInstalled: "), str(send(fld(this, f_inputAutomationConfiguration), jm_isInstalled, [])))), str(" inputAutomationModuleConfigurationList: "))), str(l_inputAutomationModuleConfigurationList)), l_INPUT_AUTOMATION_CONFIGURATION, fld(l_commonStrings, f_INIT)])),
            if(ne(l_inputAutomationModuleConfigurationList, null), [
                local(l_size, send(l_inputAutomationModuleConfigurationList, jm_size, [])),
                local(l_inputAutomationModuleConfiguration, null),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    set(l_inputAutomationModuleConfiguration, send(l_inputAutomationModuleConfigurationList, jm_get, [l_index])),
                    do(send(l_inputAutomationModuleConfiguration, jm_init, [l_abeClientInformation]))])], []),
            do(send(l_logUtil, jm_putF, ["LoadedConfiguration", l_INPUT_AUTOMATION_CONFIGURATION, fld(l_commonStrings, f_INIT)]))], [
            do(send(l_logUtil, jm_putF, ["New Configuration", l_INPUT_AUTOMATION_CONFIGURATION, fld(l_commonStrings, f_INIT)])),
            set(fld(this, f_inputAutomationConfiguration), new('JcInputAutomationConfiguration', []))])]).

