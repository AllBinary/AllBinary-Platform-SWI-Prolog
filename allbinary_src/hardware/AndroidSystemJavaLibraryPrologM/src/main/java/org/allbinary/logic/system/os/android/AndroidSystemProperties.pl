% Generated Code Do Not Modify

jclass('JcAndroidSystemProperties', 'JObject', [], [f_commonStrings = null], ['SINGLETON' = null], 'org.allbinary.logic.system.os.android', class).

jmethod('JcAndroidSystemProperties', s, jclinit, [],
    [nop,
        set(sf('JcAndroidSystemProperties', 'SINGLETON'), new('JcAndroidSystemProperties', [send(scall('JcResourceUtil', jm_getInstance, []), jm_getContext, [])]))]).

    
jmethod('JcAndroidSystemProperties', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAndroidSystemProperties', 'SINGLETON'))]).

    
jmethod('JcAndroidSystemProperties', s, jnew, [l_context],
    [ret(alloc('JcAndroidSystemProperties', jinit_JcAndroidSystemProperties, [l_context], false))]).

jmethod('JcAndroidSystemProperties', i, jinit_JcAndroidSystemProperties, [l_context],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getDeviceId, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getDeviceSoftwareVersion, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getLine1Number, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getNetworkCountryIso, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getNetworkOperator, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getNetworkOperatorName, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getSimCountryIso, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getSimOperator, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getSimOperatorName, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getSimSerialNumber, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getSubscriberId, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getVoiceMailAlphaTag, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getVoiceMailNumber, [],
    [nop,
        ret(fld(fld(this, f_commonStrings), f_DISABLE))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getNetworkType, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getPhoneType, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getBoard, [],
    [nop,
        ret(sf('JcBuild', 'BOARD'))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getBrand, [],
    [nop,
        ret(sf('JcBuild', 'BRAND'))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getDevice, [],
    [nop,
        ret(sf('JcBuild', 'DEVICE'))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getFingerprint, [],
    [nop,
        ret(sf('JcBuild', 'FINGERPRINT'))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getHost, [],
    [nop,
        ret(sf('JcBuild', 'HOST'))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getId, [],
    [nop,
        ret(sf('JcBuild', 'ID'))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getModel, [],
    [nop,
        ret(sf('JcBuild', 'MODEL'))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getProduct, [],
    [nop,
        ret(sf('JcBuild', 'PRODUCT'))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getTags, [],
    [nop,
        ret(sf('JcBuild', 'TAGS'))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getTime, [],
    [nop,
        ret(sf('JcBuild', 'TIME'))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getType, [],
    [nop,
        ret(sf('JcBuild', 'TYPE'))]).

    
jmethod('JcAndroidSystemProperties', i, jm_getUser, [],
    [nop,
        ret(sf('JcBuild', 'USER'))]).

