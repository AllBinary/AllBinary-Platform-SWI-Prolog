% Generated Code Do Not Modify

jclass('JcNullServiceReferenceFactory', 'JObject', [], [f_NULL_SERVICE_REFERENCE = null], ['instance' = null], 'org.osgi.framework', class).

jmethod('JcNullServiceReferenceFactory', s, jclinit, [],
    [nop,
        set(sf('JcNullServiceReferenceFactory', 'instance'), new('JcNullServiceReferenceFactory', []))]).

jmethod('JcNullServiceReferenceFactory', s, jnew, [],
    [ret(alloc('JcNullServiceReferenceFactory', jinit_JcNullServiceReferenceFactory, [], false))]).

jmethod('JcNullServiceReferenceFactory', i, jinit_JcNullServiceReferenceFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NULL_SERVICE_REFERENCE), new('JcNullServiceReference', []))]).

    
jmethod('JcNullServiceReferenceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullServiceReferenceFactory', 'instance'))]).

