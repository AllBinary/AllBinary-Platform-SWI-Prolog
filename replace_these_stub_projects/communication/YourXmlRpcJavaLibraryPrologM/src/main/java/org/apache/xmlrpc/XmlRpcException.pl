% Generated Code Do Not Modify

jclass('JcXmlRpcException', 'JcException', [], [], [], 'org.apache.xmlrpc', class).

jmethod('JcXmlRpcException', s, jclinit, [],
    [nop,
        do(scall('JcException', jclinit, []))]).

    
jmethod('JcXmlRpcException', s, jnew, [l_code, l_message],
    [ret(alloc('JcXmlRpcException', jinit_JcXmlRpcException, [l_code, l_message], false))]).

jmethod('JcXmlRpcException', i, jinit_JcXmlRpcException, [l_code, l_message],
    [nop,
        do(nv(this, 'JcException', jinit_JcException, [l_message]))]).

