% Generated Code Do Not Modify

jclass('JcXmlRpcClient', 'JObject', ['JcXmlRpcHandler'], [f_url = null], [], 'org.apache.xmlrpc', class).

jmethod('JcXmlRpcClient', s, jclinit, [],
    [nop]).

    
jmethod('JcXmlRpcClient', s, jnew, [l_url],
    [ret(alloc('JcXmlRpcClient', jinit_JcXmlRpcClient, [l_url], false))]).

jmethod('JcXmlRpcClient', i, jinit_JcXmlRpcClient, [l_url],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_url), new('JcURL', [l_url]))]).

    
jmethod('JcXmlRpcClient', i, jm_getURL, [],
    [nop,
        ret(fld(this, f_url))]).

    
jmethod('JcXmlRpcClient', i, jm_setBasicAuthentication, [l_user, l_password],
    [nop]).

    
jmethod('JcXmlRpcClient', i, jm_execute, [l_method, l_params],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcXmlRpcClient', i, jm_executeWithCrypt, [l_method, l_params, l_cryptInterface],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

