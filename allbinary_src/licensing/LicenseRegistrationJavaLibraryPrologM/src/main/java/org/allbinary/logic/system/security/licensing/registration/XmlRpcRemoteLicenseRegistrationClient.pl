% Generated Code Do Not Modify

jclass('JcXmlRpcRemoteLicenseRegistrationClient', 'JcXmlRpcAbeClient', [], [f_logUtil_XmlRpcRemoteLicenseRegistrationClient = null, f_PAGE = null], [], 'org.allbinary.logic.system.security.licensing.registration', class).

jmethod('JcXmlRpcRemoteLicenseRegistrationClient', s, jclinit, [],
    [nop,
        do(scall('JcXmlRpcAbeClient', jclinit, []))]).

    
jmethod('JcXmlRpcRemoteLicenseRegistrationClient', s, jnew, [l_clientInfo],
    [ret(alloc('JcXmlRpcRemoteLicenseRegistrationClient', jinit_JcXmlRpcRemoteLicenseRegistrationClient, [l_clientInfo], false))]).

jmethod('JcXmlRpcRemoteLicenseRegistrationClient', i, jinit_JcXmlRpcRemoteLicenseRegistrationClient, [l_clientInfo],
    [nop,
        do(nv(this, 'JcXmlRpcAbeClient', jinit_JcXmlRpcAbeClient, [l_clientInfo, "LicenseRegistrationServer.process"])),
        set(fld(this, f_logUtil_XmlRpcRemoteLicenseRegistrationClient), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_PAGE), "licenseregistrationserverssl.php"),
        do(send(this, jm_setServer, [0]))]).

    
jmethod('JcXmlRpcRemoteLicenseRegistrationClient', i, jm_get, [l_anyType, l_cryptInterface],
    [nop,
        try([
            local(l_server, send(send(this, jm_getClientInfo, []), jm_getLicenseServer, [send(this, jm_getServer, [])])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_TRYING)])),
            do(send(l_stringBuffer, jm_appendint, [send(this, jm_getServer, [])])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_SEP)])),
            do(send(l_stringBuffer, jm_append, [l_server])),
            do(send(fld(this, f_logUtil_XmlRpcRemoteLicenseRegistrationClient), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)), str(send(l_stringBuffer, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_GET)])),
            local(l_param, new('JcBasicArrayListD', [])),
            local(l_serverUrl, send(send(this, jm_getClientInfo, []), jm_getLicenseServer, [send(this, jm_getServer, [])])),
            local(l_index, send(l_serverUrl, jm_lastIndexOf, ["/"])),
            set(l_serverUrl, cat(str(send(l_serverUrl, jm_substring, [0, bin(i, add, l_index, 1)])), str(fld(this, f_PAGE)))),
            local(l_xmlRpcClient, new('JcXmlRpcClient', [l_serverUrl])),
            do(send(this, jm_setClient, [l_xmlRpcClient])),
            do(send(l_xmlRpcClient, jm_setBasicAuthentication, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            local(l_hashtable, l_anyType),
            do(send(fld(this, f_logUtil_XmlRpcRemoteLicenseRegistrationClient), jm_putF, [cat(str(fld(this, f_CLIENT_INFO)), str(send(l_hashtable, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_GET)])),
            do(send(l_param, jm_add, [l_hashtable])),
            local(l_result, send(l_xmlRpcClient, jm_executeWithCrypt, [send(this, jm_getRemoteMethod, []), l_param, l_cryptInterface])),
            do(send(fld(this, f_logUtil_XmlRpcRemoteLicenseRegistrationClient), jm_putF, [cat(str(fld(this, f_RESULT)), str(send(l_result, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_GET)])),
            set(sf('JcXmlRpcAbeClient', 'isOnline'), true),
            ret(l_result)], [c(['JcIOException'], l_e, [
            do(send(fld(this, f_logUtil_XmlRpcRemoteLicenseRegistrationClient), jm_putF, [cat(str(fld(this, f_TRYING_OTHER_SERVERS)), str(send(scall('JcExceptionUtil', jm_getInstance, []), jm_getStackTrace, [l_e]))), this, fld(fld(this, f_commonStrings), f_GET)])),
            if(not(send(send(l_e, jm_getMessage, []), jm_startsWith, [fld(this, f_HOST_NOT_RESOLVED)])), [
                ret(send(this, jm_tryAnother, [l_anyType]))], [
                throw(new('JcException', [fld(this, f_HOST_NOT_RESOLVED_MSG)]))])]), c(['JcXmlRpcException'], l_e, [
            do(send(fld(this, f_logUtil_XmlRpcRemoteLicenseRegistrationClient), jm_put, [fld(this, f_SERVER_REPORTED_ERROR), this, fld(fld(this, f_commonStrings), f_GET), l_e])),
            ret(send(this, jm_tryAnother, [l_anyType]))]), c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_XmlRpcRemoteLicenseRegistrationClient), jm_put, [fld(this, f_UNKNOWN_ERROR), this, fld(fld(this, f_commonStrings), f_GET), l_e])),
            ret(send(this, jm_tryAnother, [l_anyType]))])], none)]).

