% Generated Code Do Not Modify

jclass('JcAbeLicenseInterfaceFactory', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_time = 0, f_check = false, f_checkPeriod = 0, f_abeLicenseInterface = null], ['SINGLETON' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcAbeLicenseInterfaceFactory', s, jclinit, [],
    [nop,
        set(sf('JcAbeLicenseInterfaceFactory', 'SINGLETON'), new('JcAbeLicenseInterfaceFactory', []))]).

    
jmethod('JcAbeLicenseInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbeLicenseInterfaceFactory', 'SINGLETON'))]).

    
jmethod('JcAbeLicenseInterfaceFactory', s, jnew, [],
    [ret(alloc('JcAbeLicenseInterfaceFactory', jinit_JcAbeLicenseInterfaceFactory, [], false))]).

jmethod('JcAbeLicenseInterfaceFactory', i, jinit_JcAbeLicenseInterfaceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_time), 0),
        set(fld(this, f_check), false),
        set(fld(this, f_checkPeriod), 36000000),
        set(fld(this, f_abeLicenseInterface), null)]).

    
jmethod('JcAbeLicenseInterfaceFactory', i, jm_getLicenseInstance, [l_abeClientInformation],
    [nop,
        if(send(this, jm_isTimeToGetKey, []), [
            ret(send(this, jm_get, [l_abeClientInformation]))], [
            ret(fld(this, f_abeLicenseInterface))])]).

    
jmethod('JcAbeLicenseInterfaceFactory', i, jm_get, [l_abeClientInformation],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, ["Getting Keys", this, fld(fld(this, f_commonStrings), f_GET)])),
            set(fld(this, f_abeLicenseInterface), scall('JcAbeNoLicense', jm_getInstance, [])),
            local(l_licenseClient, new('JcAbeLicenseClient', [])),
            set(fld(this, f_abeLicenseInterface), send(l_licenseClient, jm_get, [l_abeClientInformation])),
            if(ne(fld(this, f_abeLicenseInterface), null), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Default Key: "), str(send(fld(this, f_abeLicenseInterface), jm_getKey, [fld(scall('JcAbeClientInformationData', jm_getInstance, []), f_KEY)]))), this, fld(fld(this, f_commonStrings), f_GET)]))], []),
            ret(fld(this, f_abeLicenseInterface))], [c(['JcIOException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Licensing IO Error", this, fld(fld(this, f_commonStrings), f_GET), l_e])),
            throw(new('JcLicensingException', ["License Server Connection Error"]))]), c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Licensing Failure", this, fld(fld(this, f_commonStrings), f_GET), l_e])),
            throw(new('JcLicensingException', [cat(str("Unknown License Failure: "), str(send(send(this, jm_getClass, []), jm_getName, [])))]))])], none)]).

    
jmethod('JcAbeLicenseInterfaceFactory', i, jm_isTimeToGetKey, [],
    [nop,
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_currentTime, send(l_calendar, jm_getTimeInMillis, [])),
        if(or(or(or(or(eq(fld(this, f_abeLicenseInterface), null), eq(fld(this, f_abeLicenseInterface), scall('JcAbeNoLicense', jm_getInstance, []))), not(send(fld(this, f_abeLicenseInterface), jm_hasKey, []))), send(this, jm_isCheck, [])), cmp(gt, bin(l, sub, l_currentTime, conv(l, fld(this, f_checkPeriod))), fld(this, f_time))), [
            set(fld(this, f_abeLicenseInterface), null),
            set(fld(this, f_time), l_currentTime),
            ret(true)], [
            ret(false)])]).

    
jmethod('JcAbeLicenseInterfaceFactory', i, jm_setCheck, [l_check],
    [nop,
        set(fld(this, f_check), l_check)]).

    
jmethod('JcAbeLicenseInterfaceFactory', i, jm_isCheck, [],
    [nop,
        ret(fld(this, f_check))]).

