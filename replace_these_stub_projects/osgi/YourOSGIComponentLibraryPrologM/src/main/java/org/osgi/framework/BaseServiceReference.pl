% Generated Code Do Not Modify

jclass('JcBaseServiceReference', 'JObject', ['JcServiceReference'], [], [], 'org.osgi.framework', class).

jmethod('JcBaseServiceReference', s, jclinit, [],
    [nop]).

jmethod('JcBaseServiceReference', s, jnew, [],
    [ret(alloc('JcBaseServiceReference', jinit_JcBaseServiceReference, [], false))]).

jmethod('JcBaseServiceReference', i, jinit_JcBaseServiceReference, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBaseServiceReference', i, jm_getProperty, [l_key],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcBaseServiceReference', i, jm_getPropertyKeys, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcBaseServiceReference', i, jm_compareTo, [l_o],
    [nop,
        throw(new('JcRuntimeException', []))]).

