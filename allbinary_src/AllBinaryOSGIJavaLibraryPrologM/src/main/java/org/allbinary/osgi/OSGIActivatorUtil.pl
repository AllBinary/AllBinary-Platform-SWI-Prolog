% Generated Code Do Not Modify

jclass('JcOSGIActivatorUtil', 'JObject', [], [], [], 'org.allbinary.osgi', class).

jmethod('JcOSGIActivatorUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcOSGIActivatorUtil', s, jnew, [],
    [ret(alloc('JcOSGIActivatorUtil', jinit_JcOSGIActivatorUtil, [], false))]).

jmethod('JcOSGIActivatorUtil', i, jinit_JcOSGIActivatorUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOSGIActivatorUtil', s, jm_registerAsService, [l_bundleContext, l_anyType, l_serviceName],
    [nop,
        do(scall('JcOSGIActivatorUtil', jm_registerAsService, [l_bundleContext, l_anyType, l_serviceName, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])]))]).

    
jmethod('JcOSGIActivatorUtil', s, jm_registerAsService, [l_bundleContext, l_anyType, l_serviceName, l_properties],
    [nop,
        local(l_serviceRegistration, send(l_bundleContext, jm_registerService, [l_serviceName, l_anyType, l_properties])),
        local(l_serviceReference, send(l_serviceRegistration, jm_getReference, [])),
        set(l_serviceReference, send(l_bundleContext, jm_getServiceReference, [l_serviceName])),
        if(eq(l_serviceReference, fld(scall('JcNullServiceReferenceFactory', jm_getInstance, []), f_NULL_SERVICE_REFERENCE)), [
            throw(new('JcException', ["No Such Service Reference"]))], [])]).

