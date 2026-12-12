% Generated Code Do Not Modify

jclass('JcAndroidOS', 'JcGenericOperatingSystem', [], [f_stringBuffer = null, f_DEVICE_ID = null, f_DEVICE_SOFTWARE_VERSION = null, f_LINE_1_NUMBER = null, f_OUYA = null], [], 'org.allbinary.logic.system.os.android', class).

jmethod('JcAndroidOS', s, jclinit, [],
    [nop,
        do(scall('JcGenericOperatingSystem', jclinit, []))]).

    
jmethod('JcAndroidOS', s, jnew, [],
    [ret(alloc('JcAndroidOS', jinit_JcAndroidOS, [], false))]).

jmethod('JcAndroidOS', i, jinit_JcAndroidOS, [],
    [nop,
        do(nv(this, 'JcGenericOperatingSystem', jinit_JcGenericOperatingSystem, [])),
        set(fld(this, f_stringBuffer), new('JcStringMaker', [])),
        set(fld(this, f_DEVICE_ID), "DeviceId"),
        set(fld(this, f_DEVICE_SOFTWARE_VERSION), "DeviceSoftwareVersion"),
        set(fld(this, f_LINE_1_NUMBER), "Line1Number"),
        set(fld(this, f_OUYA), "ouya"),
        local(l_SDK_VERSION, send(scall('JcAndroidInfoFactory', jm_getInstance, []), jm_getVersion, [])),
        if(cmp(gt, l_SDK_VERSION, 10), [
            set(fld(this, f_scalable), true)], []),
        local(l_properties, scall('JcAndroidSystemProperties', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonSeps', jm_getInstance, [])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(this, f_DEVICE_ID)])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getDeviceId, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(this, f_DEVICE_SOFTWARE_VERSION)])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getDeviceSoftwareVersion, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(this, f_LINE_1_NUMBER)])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getLine1Number, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["NetworkCountryIso"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getNetworkCountryIso, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["NetworkOperator"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getNetworkOperator, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["NetworkOperatorName"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getNetworkOperatorName, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["NetworkType"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_appendint, [send(l_properties, jm_getNetworkType, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["PhoneType"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_appendint, [send(l_properties, jm_getPhoneType, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["SimCountryIso"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getSimCountryIso, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["SimOperator"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getSimOperator, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["SimOperatorName"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getSimOperatorName, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["SimSerialNumber"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getSimSerialNumber, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["SubscriberId"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getSubscriberId, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["VoiceMailAlphaTag"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getVoiceMailAlphaTag, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)])),
        do(send(fld(this, f_stringBuffer), jm_append, ["VoiceMailNumber"])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_EQUALS)])),
        do(send(fld(this, f_stringBuffer), jm_append, [send(l_properties, jm_getVoiceMailNumber, [])])),
        do(send(fld(this, f_stringBuffer), jm_append, [fld(l_commonStrings, f_SPACE)]))]).

    
jmethod('JcAndroidOS', i, jm_isOverScan, [],
    [nop,
        local(l_properties, scall('JcAndroidSystemProperties', jm_getInstance, [])),
        if(cmp(ge, send(send(send(l_properties, jm_getDevice, []), jm_toLowerCase, []), jm_indexOf, [fld(this, f_OUYA)]), 0), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcAndroidOS', i, jm_getOverScanXPercent, [],
    [nop,
        ret(90)]).

    
jmethod('JcAndroidOS', i, jm_getOverScanYPercent, [],
    [nop,
        ret(90)]).

    
jmethod('JcAndroidOS', i, jm_toString, [],
    [nop,
        local(l_osBuffer, new('JcStringMaker', [])),
        do(send(l_osBuffer, jm_append, [sup(this, 'JcGenericOperatingSystem', jm_toString, [])])),
        do(send(l_osBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_osBuffer, jm_append, [jesc("Other System Info: \\n")])),
        do(send(l_osBuffer, jm_append, [send(fld(this, f_stringBuffer), jm_toString, [])])),
        ret(send(l_osBuffer, jm_toString, []))]).

