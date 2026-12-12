% Generated Code Do Not Modify

jclass('JcInputAutomationRobotBundleActivator', 'JObject', ['JcBundleActivator'], [f_logUtil = null, f_commonStrings = null, f_inputRobotInterface = null, f_serviceFactory = null], [], 'org.allbinary.input.automation.robot.osgi', class).

jmethod('JcInputAutomationRobotBundleActivator', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationRobotBundleActivator', s, jnew, [],
    [ret(alloc('JcInputAutomationRobotBundleActivator', jinit_JcInputAutomationRobotBundleActivator, [], false))]).

jmethod('JcInputAutomationRobotBundleActivator', i, jinit_JcInputAutomationRobotBundleActivator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_init, []))]).

    
jmethod('JcInputAutomationRobotBundleActivator', i, jm_init, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcInputAutomationRobotBundleActivator', i, jm_registerAsService, [l_bundleContext],
    [nop,
        do(scall('JcOSGIActivatorUtil', jm_registerAsService, [l_bundleContext, send(this, jm_getServiceFactory, []), send(cls('JcInputAutomationRobotServiceInterface'), jm_getName, [])]))]).

    
jmethod('JcInputAutomationRobotBundleActivator', i, jm_getInputAutomationRobotChangeListener, [l_context],
    [nop,
        local(l_serviceReference, send(l_context, jm_getServiceReference, [send(cls('JcInputAutomationRobotChangeListener'), jm_getName, [])])),
        if(ne(l_serviceReference, null), [
            local(l_inputAutomationRobotChangeListener, send(l_context, jm_getService, [l_serviceReference])),
            if(eq(l_inputAutomationRobotChangeListener, null), [
                throw(new('JcException', ["No Service For ServiceReference"]))], []),
            ret(l_inputAutomationRobotChangeListener)], [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("No ServiceReference: "), str(send(cls('JcInputAutomationRobotChangeListener'), jm_getName, []))), this, "getInputAutomationRobotChangeListener"])),
            ret(null)])]).

    
jmethod('JcInputAutomationRobotBundleActivator', i, jm_addRobots, [l_context],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "addRobots"])),
            local(l_inputAutomationRobotChangeListener, send(this, jm_getInputAutomationRobotChangeListener, [l_context])),
            if(ne(l_inputAutomationRobotChangeListener, null), [
                for([local(l_index, 0)], cmp(lt, l_index, alen(send(this, jm_getInputRobotInterface, []))), [do(pre(l_index, i, 1))], [
                    local(l_inputAutomationRobotChangeEvent, scall('JcInputAutomationRobotUtil', jm_getChangeEvent, [idx(send(this, jm_getInputRobotInterface, []), l_index)])),
                    do(send(l_inputAutomationRobotChangeListener, jm_onAdd, [l_inputAutomationRobotChangeEvent]))])], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "addModules"]))])], none)]).

    
jmethod('JcInputAutomationRobotBundleActivator', i, jm_removeRobots, [l_context],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "removeRobots"])),
            local(l_inputAutomationRobotChangeListener, send(this, jm_getInputAutomationRobotChangeListener, [l_context])),
            if(ne(l_inputAutomationRobotChangeListener, null), [
                for([local(l_index, 0)], cmp(lt, l_index, alen(send(this, jm_getInputRobotInterface, []))), [do(pre(l_index, i, 1))], [
                    local(l_inputAutomationRobotChangeEvent, scall('JcInputAutomationRobotUtil', jm_getChangeEvent, [idx(send(this, jm_getInputRobotInterface, []), l_index)])),
                    do(send(l_inputAutomationRobotChangeListener, jm_onRemove, [l_inputAutomationRobotChangeEvent]))])], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "removeRobots"]))])], none)]).

    
jmethod('JcInputAutomationRobotBundleActivator', i, jm_start, [l_context],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_START)])),
        do(send(this, jm_addRobots, [l_context])),
        do(send(this, jm_registerAsService, [l_context]))]).

    
jmethod('JcInputAutomationRobotBundleActivator', i, jm_stop, [l_context],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Stop", this, fld(fld(this, f_commonStrings), f_START)])),
        do(send(this, jm_removeRobots, [l_context]))]).

    
jmethod('JcInputAutomationRobotBundleActivator', i, jm_getServiceFactory, [],
    [nop,
        ret(fld(this, f_serviceFactory))]).

    
jmethod('JcInputAutomationRobotBundleActivator', i, jm_setServiceFactory, [l_serviceObject],
    [nop,
        set(fld(this, f_serviceFactory), l_serviceObject)]).

    
jmethod('JcInputAutomationRobotBundleActivator', i, jm_getInputRobotInterface, [],
    [nop,
        ret(fld(this, f_inputRobotInterface))]).

    
jmethod('JcInputAutomationRobotBundleActivator', i, jm_setInputRobotInterface, [l_inputRobotInterface],
    [nop,
        set(fld(this, f_inputRobotInterface), l_inputRobotInterface)]).

