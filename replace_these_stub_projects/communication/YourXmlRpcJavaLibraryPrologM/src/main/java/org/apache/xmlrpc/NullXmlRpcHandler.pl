% Generated Code Do Not Modify

jclass('JcNullXmlRpcHandler', 'JObject', ['JcXmlRpcHandler'], [], ['NULL_XML_RPC_HANDLER' = null], 'org.apache.xmlrpc', class).

jmethod('JcNullXmlRpcHandler', s, jclinit, [],
    [nop,
        set(sf('JcNullXmlRpcHandler', 'NULL_XML_RPC_HANDLER'), new('JcNullXmlRpcHandler', []))]).

jmethod('JcNullXmlRpcHandler', s, jnew, [],
    [ret(alloc('JcNullXmlRpcHandler', jinit_JcNullXmlRpcHandler, [], false))]).

jmethod('JcNullXmlRpcHandler', i, jinit_JcNullXmlRpcHandler, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullXmlRpcHandler', i, jm_execute, [l_method, l_params],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

