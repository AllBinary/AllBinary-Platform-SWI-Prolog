% Generated Code Do Not Modify

jclass('JcInputAutomationBundleActivator', 'JObject', ['JcBundleActivator', 'JcInputAutomationBundleActivatorListenerInterface'], [f_logUtil = null, f_commonStrings = null], ['moduleManagementThread' = null, 'bundleContext' = null], 'bundle.input.automation', class).

jmethod('JcInputAutomationBundleActivator', s, jclinit, [],
    [nop]).

jmethod('JcInputAutomationBundleActivator', s, jnew, [],
    [ret(alloc('JcInputAutomationBundleActivator', jinit_JcInputAutomationBundleActivator, [], false))]).

jmethod('JcInputAutomationBundleActivator', i, jinit_JcInputAutomationBundleActivator, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcInputAutomationBundleActivator', s, jm_getBundleContext, [],
    [nop,
        ret(sf('JcInputAutomationBundleActivator', 'bundleContext'))]).

    
jmethod('JcInputAutomationBundleActivator', i, jm_start, [l_bundleContext],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_START)])),
            set(sf('JcInputAutomationBundleActivator', 'bundleContext'), l_bundleContext),
            set(sf('JcInputAutomationBundleActivator', 'moduleManagementThread'), new('JcThread', [new('JcInputAutomationNewBundleRunnable', [this])])),
            do(send(sf('JcInputAutomationBundleActivator', 'moduleManagementThread'), jm_start, [])),
            do(scall('JcInputAutomationJFrame', jm_create, [this]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_START), l_e])),
            throw(l_e)])], none)]).

    
jmethod('JcInputAutomationBundleActivator', i, jm_registerAsService, [],
    [nop,
        do(scall('JcOSGIActivatorUtil', jm_registerAsService, [send(this, jm_getBundleContext, []), scall('JcInputAutomationServiceFactory', jm_getInstance, []), send(cls('JcInputAutomationConfigurationModuleChangeListener'), jm_getName, [])])),
        do(scall('JcOSGIActivatorUtil', jm_registerAsService, [send(this, jm_getBundleContext, []), scall('JcInputAutomationServiceFactory', jm_getInstance, []), send(cls('JcInputAutomationRobotChangeListener'), jm_getName, [])]))]).

    
jmethod('JcInputAutomationBundleActivator', i, jm_useServices, [],
    [nop,
        do(send(new('JcInputAutomationRobotServiceConsumer', [send(this, jm_getBundleContext, [])]), jm_process, [])),
        do(send(new('JcInputAutomationModuleServiceConsumer', [send(this, jm_getBundleContext, [])]), jm_process, []))]).

    
jmethod('JcInputAutomationBundleActivator', i, jm_stop, [l_context],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "stop"])),
        if(ne(scall('JcInputAutomationJFrame', jm_getInstance, []), null), [
            do(scall('JcInputAutomationJFrame', jm_destroy, []))], [
            do(send(fld(this, f_logUtil), jm_putF, ["Nothing to stop", this, "stop"]))])]).

