% Generated Code Do Not Modify

jclass('JcOSGIServiceUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.osgi.service', class).

jmethod('JcOSGIServiceUtil', s, jclinit, [],
    [nop,
        set(sf('JcOSGIServiceUtil', 'instance'), new('JcOSGIServiceUtil', []))]).

    
jmethod('JcOSGIServiceUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOSGIServiceUtil', 'instance'))]).

    
jmethod('JcOSGIServiceUtil', s, jnew, [],
    [ret(alloc('JcOSGIServiceUtil', jinit_JcOSGIServiceUtil, [], false))]).

jmethod('JcOSGIServiceUtil', i, jinit_JcOSGIServiceUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcOSGIServiceUtil', i, jm_getServicesObjectVector, [l_bundleContext, l_serviceReferences],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        if(ne(l_serviceReferences, null), [
            local(l_size, alen(l_serviceReferences)),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Service References: "), str(l_size)), this, "getServicesObjectVector"])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_serviceReference, idx(l_serviceReferences, l_index)),
                if(ne(l_serviceReference, null), [
                    local(l_osgiServiceInterface, send(l_bundleContext, jm_getService, [l_serviceReference])),
                    if(eq(l_osgiServiceInterface, null), [
                        throw(new('JcException', ["No Service For Reference"]))], []),
                    do(send(l_vector, jm_add, [l_osgiServiceInterface]))], [])])], []),
        ret(l_vector)]).

