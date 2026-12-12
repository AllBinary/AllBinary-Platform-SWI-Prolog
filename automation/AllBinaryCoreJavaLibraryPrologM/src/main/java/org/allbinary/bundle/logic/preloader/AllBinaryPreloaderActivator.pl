% Generated Code Do Not Modify

jclass('JcAllBinaryPreloaderActivator', 'JObject', ['JcBundleActivator'], [f_logUtil = null, f_commonStrings = null], ['context' = null, 'CRYPT_REGISTRY_NAME' = null], 'org.allbinary.bundle.logic.preloader', class).

jmethod('JcAllBinaryPreloaderActivator', s, jclinit, [],
    [nop,
        set(sf('JcAllBinaryPreloaderActivator', 'CRYPT_REGISTRY_NAME'), "bundle.abcs.logic.system.loader.CryptService")]).

    
jmethod('JcAllBinaryPreloaderActivator', s, jnew, [],
    [ret(alloc('JcAllBinaryPreloaderActivator', jinit_JcAllBinaryPreloaderActivator, [], false))]).

jmethod('JcAllBinaryPreloaderActivator', i, jinit_JcAllBinaryPreloaderActivator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcAllBinaryPreloaderActivator', s, jm_getBundleContext, [],
    [nop,
        ret(sf('JcAllBinaryPreloaderActivator', 'context'))]).

    
jmethod('JcAllBinaryPreloaderActivator', i, jm_start, [l_context],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "start"])),
            set(sf('JcAllBinaryPreloaderActivator', 'context'), l_context),
            do(send(this, jm_registerAsService, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "start", l_e])),
            throw(l_e)])], none)]).

    
jmethod('JcAllBinaryPreloaderActivator', i, jm_registerAsService, [],
    [nop,
        local(l_properties, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        local(l_serviceRegistration, send(sf('JcAllBinaryPreloaderActivator', 'context'), jm_registerService, [sf('JcAllBinaryPreloaderActivator', 'CRYPT_REGISTRY_NAME'), new('JcCryptServiceFactory', []), l_properties])),
        local(l_serviceReference, send(l_serviceRegistration, jm_getReference, [])),
        set(l_serviceReference, send(sf('JcAllBinaryPreloaderActivator', 'context'), jm_getServiceReference, [sf('JcAllBinaryPreloaderActivator', 'CRYPT_REGISTRY_NAME')])),
        if(eq(l_serviceReference, null), [
            throw(new('JcException', ["No Such Service Reference"]))], [])]).

    
jmethod('JcAllBinaryPreloaderActivator', i, jm_stop, [l_context],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "stop"]))]).

