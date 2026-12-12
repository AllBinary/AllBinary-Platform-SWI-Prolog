% Generated Code Do Not Modify

jclass('JcInputAutomationModuleFactoryFactory', 'JObject', [], [f_logUtil = null, f_hashMap = null, f_defaultListModelHelper = null, f_helpSetListenerInterface = null], [], 'org.allbinary.input.automation.module', class).

jmethod('JcInputAutomationModuleFactoryFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationModuleFactoryFactory', s, jnew, [l_inputAutomationModuleConfigurations, l_helpSetListenerInterface],
    [ret(alloc('JcInputAutomationModuleFactoryFactory', jinit_JcInputAutomationModuleFactoryFactory, [l_inputAutomationModuleConfigurations, l_helpSetListenerInterface], false))]).

jmethod('JcInputAutomationModuleFactoryFactory', i, jinit_JcInputAutomationModuleFactoryFactory, [l_inputAutomationModuleConfigurations, l_helpSetListenerInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_helpSetListenerInterface), l_helpSetListenerInterface),
        set(fld(this, f_defaultListModelHelper), new('JcDefaultListModelHelper', [])),
        set(fld(this, f_hashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_collection, send(send(l_inputAutomationModuleConfigurations, jm_getHashMap, []), jm_values, [])),
        local(l_iterator, send(l_collection, jm_iterator, [])),
        local(l_inputAutomationModuleConfiguration, null),
        while(send(l_iterator, jm_hasNext, []), [
            set(l_inputAutomationModuleConfiguration, send(l_iterator, jm_next, [])),
            do(send(this, jm_add, [l_inputAutomationModuleConfiguration]))]),
        do(send(fld(this, f_defaultListModelHelper), jm_initDefaultModelList, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str(cat(str("Loaded "), str(send(fld(this, f_hashMap), jm_size, [])))), str("/"))), str(send(send(fld(this, f_defaultListModelHelper), jm_getListModel, []), jm_getSize, [])))), str(" Input Automation Modules")), this, "Contructor"]))]).

    
jmethod('JcInputAutomationModuleFactoryFactory', i, jm_add, [l_inputAutomationModuleConfiguration],
    [nop,
        local(l_inputAutomationModuleInterface, send(l_inputAutomationModuleConfiguration, jm_getInputAutomationModuleInterface, [])),
        do(send(fld(this, f_hashMap), jm_put, [send(l_inputAutomationModuleConfiguration, jm_getName, []), l_inputAutomationModuleInterface])),
        do(send(fld(this, f_defaultListModelHelper), jm_add, [send(l_inputAutomationModuleConfiguration, jm_getName, [])])),
        local(l_helpSet, send(l_inputAutomationModuleInterface, jm_getHelpSet, [])),
        if(not(scall('JcJavaHelpSetNotifier', jm_isNotified, [l_helpSet])), [
            local(l_helpSetEvent, new('JcHelpSetEvent', [this, l_helpSet, sf('JcHelpSetEvent', 'HELPSET_ADDED')])),
            do(send(fld(this, f_helpSetListenerInterface), jm_helpSetAdded, [l_helpSetEvent]))], [])]).

    
jmethod('JcInputAutomationModuleFactoryFactory', i, jm_getListModel, [],
    [nop,
        ret(send(fld(this, f_defaultListModelHelper), jm_getListModel, []))]).

    
jmethod('JcInputAutomationModuleFactoryFactory', i, jm_getInstance, [l_moduleName],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Getting Module: "), str(l_moduleName)), this, fld(l_commonStrings, f_GET_INSTANCE)])),
        local(l_inputAutomationModuleFactoryInterface, send(fld(this, f_hashMap), jm_get, [l_moduleName])),
        if(eq(l_inputAutomationModuleFactoryInterface, null), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str("Module: "), str(l_moduleName))), str(" was null")), this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
        ret(l_inputAutomationModuleFactoryInterface)]).

