% Generated Code Do Not Modify

jclass('JcClientInformation', 'JObject', ['JcAbeClientInformationInterface'], [f_operatingSystemInterface = null, f_tsUtil = null, f_name = null, f_shortName = null, f_version = null, f_specialName = null, f_hardSale = false, f_licenseId = null, f_licenseServers = null], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcClientInformation', s, jclinit, [],
    [nop]).

    
jmethod('JcClientInformation', s, jnew, [l_name, l_version, l_specialName, l_shortName],
    [ret(alloc('JcClientInformation', jinit_JcClientInformation, [l_name, l_version, l_specialName, l_shortName], false))]).

jmethod('JcClientInformation', i, jinit_JcClientInformation, [l_name, l_version, l_specialName, l_shortName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_operatingSystemInterface), sf('JcNoOperatingSystem', 'NO_OPERATING_SYSTEM')),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_hardSale), true),
        set(fld(this, f_licenseId), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_licenseServers), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_version), l_version),
        set(fld(this, f_specialName), l_specialName),
        set(fld(this, f_shortName), send(send(send(send(new('JcStringMaker', []), jm_append, [l_shortName]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_UNDERSCORE)]), jm_append, [l_version]), jm_toString, [])),
        do(send(this, jm_init, []))]).

    
jmethod('JcClientInformation', i, jm_init, [],
    [nop]).

    
jmethod('JcClientInformation', i, jm_getOperatingSystemInterface, [],
    [nop,
        ret(fld(this, f_operatingSystemInterface))]).

    
jmethod('JcClientInformation', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcClientInformation', i, jm_getSpecialName, [],
    [nop,
        ret(fld(this, f_specialName))]).

    
jmethod('JcClientInformation', i, jm_getVersion, [],
    [nop,
        ret(fld(this, f_version))]).

    
jmethod('JcClientInformation', i, jm_getLicenseId, [],
    [nop,
        ret(fld(this, f_licenseId))]).

    
jmethod('JcClientInformation', i, jm_getLicenseServers, [],
    [nop,
        ret(fld(this, f_licenseServers))]).

    
jmethod('JcClientInformation', i, jm_getLicenseServer, [l_index],
    [nop,
        ret(idx(fld(fld(this, f_licenseServers), f_objectArray), l_index))]).

    
jmethod('JcClientInformation', i, jm_getNumberOfLicenseServers, [],
    [nop,
        ret(send(fld(this, f_licenseServers), jm_size, []))]).

    
jmethod('JcClientInformation', i, jm_toHashtable, [],
    [nop,
        local(l_abeClientInformationData, scall('JcAbeClientInformationData', jm_getInstance, [])),
        local(l_genericOperatingSystem, send(this, jm_getOperatingSystemInterface, [])),
        local(l_clientInfoHashtable, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        do(send(l_clientInfoHashtable, jm_put, [fld(l_abeClientInformationData, f_NAME), fld(this, f_name)])),
        do(send(l_clientInfoHashtable, jm_put, [fld(l_abeClientInformationData, f_VERSION), fld(this, f_version)])),
        do(send(l_clientInfoHashtable, jm_put, [fld(l_abeClientInformationData, f_SPECIALNAME), fld(this, f_specialName)])),
        do(send(l_clientInfoHashtable, jm_put, [fld(l_abeClientInformationData, f_LICENSEID), send(this, jm_getLicenseId, [])])),
        do(send(l_clientInfoHashtable, jm_put, [fld(l_abeClientInformationData, f_OSNAME), send(l_genericOperatingSystem, jm_getName, [])])),
        do(send(l_clientInfoHashtable, jm_put, [fld(l_abeClientInformationData, f_OSARCH), send(l_genericOperatingSystem, jm_getArch, [])])),
        do(send(l_clientInfoHashtable, jm_put, [fld(l_abeClientInformationData, f_OSVERSION), send(l_genericOperatingSystem, jm_getVersion, [])])),
        do(send(l_clientInfoHashtable, jm_put, [fld(l_abeClientInformationData, f_OS), send(l_genericOperatingSystem, jm_toString, [])])),
        local(l_hardwareInterface, send(scall('JcSystemHardwareFactory', jm_getInstance, []), jm_getInstance, [l_genericOperatingSystem])),
        local(l_hardwareString, send(l_hardwareInterface, jm_toString, [])),
        do(send(l_clientInfoHashtable, jm_put, [fld(l_abeClientInformationData, f_HARDWARE), l_hardwareString])),
        ret(l_clientInfoHashtable)]).

    
jmethod('JcClientInformation', i, jm_isSameId, [l_alicenseId],
    [nop,
        if(eq(send(fld(this, f_tsUtil), jm_compareTo, [send(this, jm_getLicenseId, []), l_alicenseId]), 0), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcClientInformation', i, jm_isLargerOrDifferentServerList, [l_list],
    [nop,
        local(l_size, bin(i, sub, send(l_list, jm_size, []), 1)),
        local(l_currentSize, bin(i, sub, send(fld(this, f_licenseServers), jm_size, []), 1)),
        if(cmp(gt, l_size, l_currentSize), [
            ret(true)], []),
        for([local(l_index, l_size)], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_newServerName, idx(fld(l_list, f_objectArray), l_index)),
            for([local(l_index2, l_currentSize)], cmp(ge, l_index2, 0), [do(pre(l_index2, i, -1))], [
                local(l_nextOldServerName, idx(fld(fld(this, f_licenseServers), f_objectArray), l_index)),
                if(ne(send(fld(this, f_tsUtil), jm_compareTo, [l_newServerName, l_nextOldServerName]), 0), [
                    ret(true)], [])])]),
        ret(false)]).

    
jmethod('JcClientInformation', i, jm_setHardSale, [l_hardSale],
    [nop,
        set(fld(this, f_hardSale), l_hardSale)]).

    
jmethod('JcClientInformation', i, jm_isHardSale, [],
    [nop,
        ret(fld(this, f_hardSale))]).

    
jmethod('JcClientInformation', i, jm_setOperatingSystemInterface, [l_operatingSystemInterface],
    [nop,
        set(fld(this, f_operatingSystemInterface), l_operatingSystemInterface)]).

    
jmethod('JcClientInformation', i, jm_setLicenseId, [l_licenseId],
    [nop,
        set(fld(this, f_licenseId), l_licenseId)]).

    
jmethod('JcClientInformation', i, jm_setLicenseServers, [l_licenseServers],
    [nop,
        set(fld(this, f_licenseServers), l_licenseServers)]).

    
jmethod('JcClientInformation', i, jm_toShortString, [],
    [nop,
        ret(fld(this, f_shortName))]).

