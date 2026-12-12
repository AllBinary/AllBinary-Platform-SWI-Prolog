% Generated Code Do Not Modify

jclass('JcInputAutomationModuleOSGIServiceVisitor', 'JObject', ['JcOSGIServiceVisitorInterface'], [f_logUtil = null, f_commonStrings = null], [], 'org.allbinary.input.automation.module.osgi', class).

jmethod('JcInputAutomationModuleOSGIServiceVisitor', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationModuleOSGIServiceVisitor', s, jnew, [],
    [ret(alloc('JcInputAutomationModuleOSGIServiceVisitor', jinit_JcInputAutomationModuleOSGIServiceVisitor, [], false))]).

jmethod('JcInputAutomationModuleOSGIServiceVisitor', i, jinit_JcInputAutomationModuleOSGIServiceVisitor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcInputAutomationModuleOSGIServiceVisitor', i, jm_visit, [l_anyType],
    [ret(overload(this, [jm_visit__1, jm_visit__2], [['?'], ['L:JcOSGIServiceInterface']], [l_anyType]))]).

jmethod('JcInputAutomationModuleOSGIServiceVisitor', i, jm_visit__1, [l_anyType],
    [nop,
        ret(send(this, jm_visit, [l_anyType]))]).

    
jmethod('JcInputAutomationModuleOSGIServiceVisitor', i, jm_visit__2, [l_osgiServiceInterface],
    [nop,
        try([
            local(l_inputAutomationModuleService, l_osgiServiceInterface),
            local(l_inputAutomationModuleInterfaceArray, send(l_inputAutomationModuleService, jm_getInputAutomationModuleInterfaceArray, [])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_inputAutomationModuleInterfaceArray)), [do(pre(l_index, i, 1))], [
                do(send(scall('JcInputAutomationJFrame', jm_getInstance, []), jm_onAdd, [scall('JcInputAutomationConfigurationUtil', jm_getChangeEvent, [idx(l_inputAutomationModuleInterfaceArray, l_index)])]))]),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "visit", l_e])),
            ret(false)])], none)]).

