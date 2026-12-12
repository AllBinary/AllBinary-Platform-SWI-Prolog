% Generated Code Do Not Modify

jclass('JcNullServiceReference', 'JObject', [], [], [], 'org.osgi.framework', class).

jmethod('JcNullServiceReference', s, jclinit, [],
    [nop]).

jmethod('JcNullServiceReference', s, jnew, [],
    [ret(alloc('JcNullServiceReference', jinit_JcNullServiceReference, [], false))]).

jmethod('JcNullServiceReference', i, jinit_JcNullServiceReference, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullServiceReference', i, jm_getProperty, [l_key],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcNullServiceReference', i, jm_getPropertyKeys, [],
    [nop,
        ret(send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, []))]).

    
jmethod('JcNullServiceReference', i, jm_compareTo, [l_o],
    [nop,
        throw(new('JcRuntimeException', []))]).

