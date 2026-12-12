% Generated Code Do Not Modify

jclass('JcXmlRpcAbeClient', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_remoteMethod = null, f_clientInfo = null, f_client = null, f_server = 0, f_start = 0, f_maxServers = 0, f_isDone = false, f_START_SERVER = null, f_TRYING = null, f_SEP = null, f_CLIENT_INFO = null, f_RESULT = null, f_INVALID = null, f_EXCEPTION_IN_CLIENT = null, f_SERVER_REPORTED_ERROR = null, f_UNKNOWN_ERROR = null, f_TRYING_OTHER_SERVERS = null, f_HOST_NOT_RESOLVED_MSG = null, f_HOST_NOT_RESOLVED = null, f_myRandomFactory = null], ['isOnline' = false], 'org.allbinary.logic.communication.xmlrpc', class).

jmethod('JcXmlRpcAbeClient', s, jclinit, [],
    [nop,
        set(sf('JcXmlRpcAbeClient', 'isOnline'), true)]).

    
jmethod('JcXmlRpcAbeClient', s, jnew, [l_clientInfo, l_remoteMethod],
    [ret(alloc('JcXmlRpcAbeClient', jinit_JcXmlRpcAbeClient, [l_clientInfo, l_remoteMethod], false))]).

jmethod('JcXmlRpcAbeClient', i, jinit_JcXmlRpcAbeClient, [l_clientInfo, l_remoteMethod],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_client), sf('JcNullXmlRpcHandler', 'NULL_XML_RPC_HANDLER')),
        set(fld(this, f_START_SERVER), "Start With Server #"),
        set(fld(this, f_TRYING), "Trying Server #"),
        set(fld(this, f_SEP), fld(scall('JcCommonLabels', jm_getInstance, []), f_COLON_SEP)),
        set(fld(this, f_CLIENT_INFO), jesc("Client Info: \\n")),
        set(fld(this, f_RESULT), cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_RESULT_)), str(fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)))),
        set(fld(this, f_INVALID), "License data is Invalid Trying Other Servers"),
        set(fld(this, f_EXCEPTION_IN_CLIENT), "Exception in client"),
        set(fld(this, f_SERVER_REPORTED_ERROR), "Server reported error"),
        set(fld(this, f_UNKNOWN_ERROR), "Unknown License Retrieval Failure"),
        set(fld(this, f_TRYING_OTHER_SERVERS), "IOException Trying Other Servers"),
        set(fld(this, f_HOST_NOT_RESOLVED_MSG), "Not Trying Again Since Host Unresolved"),
        set(fld(this, f_HOST_NOT_RESOLVED), "Host is unresolved"),
        set(fld(this, f_myRandomFactory), scall('JcMyRandomFactory', jm_getInstance, [])),
        set(fld(this, f_remoteMethod), l_remoteMethod),
        set(fld(this, f_clientInfo), l_clientInfo),
        if(cmp(gt, send(l_clientInfo, jm_getNumberOfLicenseServers, []), 1), [
            set(fld(this, f_maxServers), bin(i, sub, send(l_clientInfo, jm_getNumberOfLicenseServers, []), 2)),
            set(fld(this, f_start), bin(i, add, send(fld(this, f_myRandomFactory), jm_getAbsoluteNextInt, [fld(this, f_maxServers)]), 1))], [
            if(eq(send(l_clientInfo, jm_getNumberOfLicenseServers, []), 1), [
            set(fld(this, f_maxServers), 0),
            set(fld(this, f_start), 0)], [])]),
        set(fld(this, f_isDone), false),
        set(fld(this, f_server), fld(this, f_start)),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_START_SERVER)])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getServer, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(l_clientInfo, jm_getLicenseServer, [send(this, jm_getServer, [])])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))]).

    
jmethod('JcXmlRpcAbeClient', i, jm_get, [l_anyType],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this])),
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcXmlRpcAbeClient', i, jm_tryAnother, [l_anyType],
    [nop,
        if(cmp(lt, send(this, jm_getServer, []), send(this, jm_getMaxServers, [])), [
            do(send(this, jm_setServer, [bin(i, add, send(this, jm_getServer, []), 1)]))], [
            do(send(this, jm_setServer, [0]))]),
        if(and(ne(send(this, jm_getServer, []), send(this, jm_getStart, [])), not(send(this, jm_isIsDone, []))), [
            ret(send(this, jm_get, [l_anyType]))], [
            do(send(this, jm_setIsDone, [true]))]),
        throw(new('JcException', ["Tried All Servers But Still Failed"]))]).

    
jmethod('JcXmlRpcAbeClient', i, jm_getClientInfo, [],
    [nop,
        ret(fld(this, f_clientInfo))]).

    
jmethod('JcXmlRpcAbeClient', i, jm_getClient, [],
    [nop,
        ret(fld(this, f_client))]).

    
jmethod('JcXmlRpcAbeClient', i, jm_setClient, [l_client],
    [nop,
        set(fld(this, f_client), l_client)]).

    
jmethod('JcXmlRpcAbeClient', i, jm_getServer, [],
    [nop,
        ret(fld(this, f_server))]).

    
jmethod('JcXmlRpcAbeClient', i, jm_setServer, [l_server],
    [nop,
        set(fld(this, f_server), l_server)]).

    
jmethod('JcXmlRpcAbeClient', i, jm_getStart, [],
    [nop,
        ret(fld(this, f_start))]).

    
jmethod('JcXmlRpcAbeClient', i, jm_setStart, [l_start],
    [nop,
        set(fld(this, f_start), l_start)]).

    
jmethod('JcXmlRpcAbeClient', i, jm_getMaxServers, [],
    [nop,
        ret(fld(this, f_maxServers))]).

    
jmethod('JcXmlRpcAbeClient', i, jm_setMaxServers, [l_maxServers],
    [nop,
        set(fld(this, f_maxServers), l_maxServers)]).

    
jmethod('JcXmlRpcAbeClient', i, jm_isIsDone, [],
    [nop,
        ret(fld(this, f_isDone))]).

    
jmethod('JcXmlRpcAbeClient', i, jm_setIsDone, [l_isDone],
    [nop,
        set(fld(this, f_isDone), l_isDone)]).

    
jmethod('JcXmlRpcAbeClient', i, jm_getRemoteMethod, [],
    [nop,
        ret(fld(this, f_remoteMethod))]).

