% Generated Code Do Not Modify

jclass('JcXmlRpcRemoteLogClient', 'JcXmlRpcAbeClient', [], [f_noCrypt = null], [], 'org.allbinary.logic.communication.log', class).

jmethod('JcXmlRpcRemoteLogClient', s, jclinit, [],
    [nop,
        do(scall('JcXmlRpcAbeClient', jclinit, []))]).

    
jmethod('JcXmlRpcRemoteLogClient', s, jnew, [l_clientInfo],
    [ret(alloc('JcXmlRpcRemoteLogClient', jinit_JcXmlRpcRemoteLogClient, [l_clientInfo], false))]).

jmethod('JcXmlRpcRemoteLogClient', i, jinit_JcXmlRpcRemoteLogClient, [l_clientInfo],
    [nop,
        do(nv(this, 'JcXmlRpcAbeClient', jinit_JcXmlRpcAbeClient, [l_clientInfo, "SSLLogServ.logUtil"])),
        set(fld(this, f_noCrypt), new('JcNoCrypt', []))]).

    
jmethod('JcXmlRpcRemoteLogClient', i, jm_get, [l_anyType],
    [nop,
        try([
            local(l_param, new('JcBasicArrayListD', [])),
            local(l_serverUrl, send(send(this, jm_getClientInfo, []), jm_getLicenseServer, [send(this, jm_getServer, [])])),
            local(l_index, send(l_serverUrl, jm_lastIndexOf, ["/"])),
            set(l_serverUrl, cat(str(send(l_serverUrl, jm_substring, [0, bin(i, add, l_index, 1)])), str("logservssl.php"))),
            local(l_xmlRpcClient, new('JcXmlRpcClient', [l_serverUrl])),
            do(send(this, jm_setClient, [l_xmlRpcClient])),
            do(send(l_xmlRpcClient, jm_setBasicAuthentication, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            local(l_hashtable, l_anyType),
            do(send(l_param, jm_add, [l_hashtable])),
            local(l_result, send(l_xmlRpcClient, jm_executeWithCrypt, [send(this, jm_getRemoteMethod, []), l_param, fld(this, f_noCrypt)])),
            do(rt(println, [str(cat(str(cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_RESULT_)), str(fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)))), str(send(l_result, jm_toString, []))))])),
            ret(l_result)], [c(['JcIOException'], l_e, [
            do(rt(println, [str("IOException Trying Other Servers")])),
            if(not(send(send(l_e, jm_getMessage, []), jm_startsWith, [fld(this, f_HOST_NOT_RESOLVED)])), [
                ret(send(this, jm_tryAnother, [l_anyType]))], [
                throw(new('JcException', [fld(this, f_HOST_NOT_RESOLVED_MSG)]))])]), c(['JcXmlRpcException'], l_e, [
            ret(send(this, jm_tryAnother, [l_anyType]))]), c(['JcException'], l_e, [
            ret(send(this, jm_tryAnother, [l_anyType]))])], none)]).

