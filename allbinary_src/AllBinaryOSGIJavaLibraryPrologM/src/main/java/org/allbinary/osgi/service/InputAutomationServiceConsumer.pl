% Generated Code Do Not Modify

jclass('JcInputAutomationServiceConsumer', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_osgiServiceUtil = null, f_registryName = null, f_bundleContext = null, f_osgiServiceVisitorInterface = null], [], 'org.allbinary.osgi.service', class).

jmethod('JcInputAutomationServiceConsumer', s, jclinit, [],
    [nop]).

    
jmethod('JcInputAutomationServiceConsumer', s, jnew, [l_registryName, l_bundleContext, l_osgiServiceVisitorInterface],
    [ret(alloc('JcInputAutomationServiceConsumer', jinit_JcInputAutomationServiceConsumer, [l_registryName, l_bundleContext, l_osgiServiceVisitorInterface], false))]).

jmethod('JcInputAutomationServiceConsumer', i, jinit_JcInputAutomationServiceConsumer, [l_registryName, l_bundleContext, l_osgiServiceVisitorInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_osgiServiceUtil), scall('JcOSGIServiceUtil', jm_getInstance, [])),
        do(send(this, jm_setRegistryName, [l_registryName])),
        do(send(this, jm_setBundleContext, [l_bundleContext])),
        do(send(this, jm_setOsgiServiceVisitorInterface, [l_osgiServiceVisitorInterface]))]).

    
jmethod('JcInputAutomationServiceConsumer', i, jm_process, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
        local(l_vector, send(fld(this, f_osgiServiceUtil), jm_getServicesObjectVector, [send(this, jm_getBundleContext, []), send(this, jm_getServiceReferences, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str("Processing "), str(send(l_vector, jm_size, [])))), str(" Services")), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
        local(l_size, send(l_vector, jm_size, [])),
        local(l_osgiServiceInterface, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_osgiServiceInterface, send(l_vector, jm_get, [l_index])),
            if(not(send(send(this, jm_getOsgiServiceVisitorInterface, []), jm_visit, [l_osgiServiceInterface])), [
                throw(new('JcException', [cat(str("Unable to process service: "), str(l_osgiServiceInterface))]))], [])])]).

    
jmethod('JcInputAutomationServiceConsumer', i, jm_getServiceReferences, [],
    [nop,
        ret(send(send(this, jm_getBundleContext, []), jm_getServiceReferences, [send(this, jm_getRegistryName, []), null]))]).

    
jmethod('JcInputAutomationServiceConsumer', i, jm_getBundleContext, [],
    [nop,
        ret(fld(this, f_bundleContext))]).

    
jmethod('JcInputAutomationServiceConsumer', i, jm_setBundleContext, [l_aBundleContext],
    [nop,
        set(fld(this, f_bundleContext), l_aBundleContext)]).

    
jmethod('JcInputAutomationServiceConsumer', i, jm_getRegistryName, [],
    [nop,
        ret(fld(this, f_registryName))]).

    
jmethod('JcInputAutomationServiceConsumer', i, jm_setRegistryName, [l_registryName],
    [nop,
        set(fld(this, f_registryName), l_registryName)]).

    
jmethod('JcInputAutomationServiceConsumer', i, jm_getOsgiServiceVisitorInterface, [],
    [nop,
        ret(fld(this, f_osgiServiceVisitorInterface))]).

    
jmethod('JcInputAutomationServiceConsumer', i, jm_setOsgiServiceVisitorInterface, [l_osgiServiceVisitorInterface],
    [nop,
        set(fld(this, f_osgiServiceVisitorInterface), l_osgiServiceVisitorInterface)]).

