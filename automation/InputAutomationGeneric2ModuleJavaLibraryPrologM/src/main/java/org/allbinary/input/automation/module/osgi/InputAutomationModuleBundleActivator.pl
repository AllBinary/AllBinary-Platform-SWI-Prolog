% Generated Code Do Not Modify

jclass('JcInputAutomationModuleBundleActivator', 'JObject', ['JcBundleActivator'], [f_logUtil = null, f_commonStrings = null, f_inputAutomationModuleInterface = null, f_serviceFactory = null], [], 'org.allbinary.input.automation.module.osgi', class).

jmethod('JcInputAutomationModuleBundleActivator', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationModuleBundleActivator', s, jnew, [],
    [ret(alloc('JcInputAutomationModuleBundleActivator', jinit_JcInputAutomationModuleBundleActivator, [], false))]).

jmethod('JcInputAutomationModuleBundleActivator', i, jinit_JcInputAutomationModuleBundleActivator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_init, []))]).

    
jmethod('JcInputAutomationModuleBundleActivator', i, jm_init, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcInputAutomationModuleBundleActivator', i, jm_getInputAutomationConfigurationModuleChangeListener, [l_context],
    [nop,
        local(l_serviceReference, send(l_context, jm_getServiceReference, [send(cls('JcInputAutomationConfigurationModuleChangeListener'), jm_getName, [])])),
        if(ne(l_serviceReference, null), [
            local(l_inputAutomationConfigurationModuleChangeListener, send(l_context, jm_getService, [l_serviceReference])),
            if(eq(l_inputAutomationConfigurationModuleChangeListener, null), [
                throw(new('JcException', ["No Service For ServiceReference"]))], []),
            ret(l_inputAutomationConfigurationModuleChangeListener)], [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("No ServiceReference: "), str(send(cls('JcInputAutomationConfigurationModuleChangeListener'), jm_getName, []))), this, "addModules"])),
            ret(null)])]).

    
jmethod('JcInputAutomationModuleBundleActivator', i, jm_addModules, [l_context],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "addModules"])),
            local(l_inputAutomationConfigurationModuleChangeListener, send(this, jm_getInputAutomationConfigurationModuleChangeListener, [l_context])),
            if(ne(l_inputAutomationConfigurationModuleChangeListener, null), [
                for([local(l_index, 0)], cmp(lt, l_index, alen(send(this, jm_getInputAutomationModuleInterface, []))), [do(pre(l_index, i, 1))], [
                    local(l_inputAutomationConfigurationModuleChangeEvent, scall('JcInputAutomationConfigurationUtil', jm_getChangeEvent, [idx(send(this, jm_getInputAutomationModuleInterface, []), l_index)])),
                    do(send(l_inputAutomationConfigurationModuleChangeListener, jm_onAdd, [l_inputAutomationConfigurationModuleChangeEvent]))])], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "addModules"]))])], none)]).

    
jmethod('JcInputAutomationModuleBundleActivator', i, jm_registerAsService, [l_bundleContext],
    [nop,
        do(scall('JcOSGIActivatorUtil', jm_registerAsService, [l_bundleContext, send(this, jm_getServiceFactory, []), send(cls('JcInputAutomationModuleServiceInterface'), jm_getName, [])]))]).

    
jmethod('JcInputAutomationModuleBundleActivator', i, jm_removeModules, [l_context],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "removeModules"])),
            local(l_inputAutomationConfigurationModuleChangeListener, send(this, jm_getInputAutomationConfigurationModuleChangeListener, [l_context])),
            if(ne(l_inputAutomationConfigurationModuleChangeListener, null), [
                for([local(l_index, 0)], cmp(lt, l_index, alen(send(this, jm_getInputAutomationModuleInterface, []))), [do(pre(l_index, i, 1))], [
                    local(l_inputAutomationConfigurationModuleChangeEvent, scall('JcInputAutomationConfigurationUtil', jm_getChangeEvent, [idx(send(this, jm_getInputAutomationModuleInterface, []), l_index)])),
                    do(send(l_inputAutomationConfigurationModuleChangeListener, jm_onRemove, [l_inputAutomationConfigurationModuleChangeEvent]))])], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "removeModules"]))])], none)]).

    
jmethod('JcInputAutomationModuleBundleActivator', i, jm_start, [l_context],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_START)])),
        do(send(this, jm_addModules, [l_context])),
        do(send(this, jm_registerAsService, [l_context]))]).

    
jmethod('JcInputAutomationModuleBundleActivator', i, jm_stop, [l_context],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "stop"])),
        do(send(this, jm_removeModules, [l_context]))]).

    
jmethod('JcInputAutomationModuleBundleActivator', i, jm_getInputAutomationModuleInterface, [],
    [nop,
        ret(fld(this, f_inputAutomationModuleInterface))]).

    
jmethod('JcInputAutomationModuleBundleActivator', i, jm_setInputAutomationModuleInterface, [l_inputAutomationModuleInterface],
    [nop,
        set(fld(this, f_inputAutomationModuleInterface), l_inputAutomationModuleInterface)]).

    
jmethod('JcInputAutomationModuleBundleActivator', i, jm_getServiceFactory, [],
    [nop,
        ret(fld(this, f_serviceFactory))]).

    
jmethod('JcInputAutomationModuleBundleActivator', i, jm_setServiceFactory, [l_serviceObject],
    [nop,
        set(fld(this, f_serviceFactory), l_serviceObject)]).

