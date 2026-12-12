% Generated Code Do Not Modify

jclass('JcInitDbHelperFactory', 'JObject', [], [], ['CLASSNAME' = null], 'org.allbinary.business.init.db', class).

jmethod('JcInitDbHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcInitDbHelperFactory', 'CLASSNAME'), "org.allbinary.business.installer.InitDbCrypted")]).

    
jmethod('JcInitDbHelperFactory', s, jnew, [],
    [ret(alloc('JcInitDbHelperFactory', jinit_JcInitDbHelperFactory, [], false))]).

jmethod('JcInitDbHelperFactory', i, jinit_JcInitDbHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInitDbHelperFactory', s, jm_getInstance, [l_abeClientInformation, l_databaseConnectionInfoInterface],
    [nop,
        local(l_params, newarr([1], null)),
        local(l_classes, newarr([1], null)),
        set(idx(l_classes, 0), cls('JcDatabaseConnectionInfoInterface')),
        set(idx(l_params, 0), l_databaseConnectionInfoInterface),
        local(l_anyType, send(scall('JcAbeFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, sf('JcInitDbHelperFactory', 'CLASSNAME'), l_classes, l_params])),
        ret(l_anyType)]).

    
jmethod('JcInitDbHelperFactory', s, jm_getInstance, [l_abeClientInformation],
    [nop,
        local(l_anyType, send(scall('JcAbeFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, sf('JcInitDbHelperFactory', 'CLASSNAME'), null, null])),
        ret(l_anyType)]).

