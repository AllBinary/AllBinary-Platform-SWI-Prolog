% Generated Code Do Not Modify

jclass('JcStoreTagWorkFlowHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'taghelpers', class).

jmethod('JcStoreTagWorkFlowHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcStoreTagWorkFlowHelperFactory', 'CLASSNAME'), "taghelpers.StoreTagWorkFlowHelper"),
        set(sf('JcStoreTagWorkFlowHelperFactory', 'FACTORYNAME'), "taghelpers.StoreTagWorkFlowHelperFactory")]).

    
jmethod('JcStoreTagWorkFlowHelperFactory', s, jnew, [],
    [ret(alloc('JcStoreTagWorkFlowHelperFactory', jinit_JcStoreTagWorkFlowHelperFactory, [], false))]).

jmethod('JcStoreTagWorkFlowHelperFactory', i, jinit_JcStoreTagWorkFlowHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStoreTagWorkFlowHelperFactory', i, jm_getInstance, [l_propertiesHashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcStoreTagWorkFlowHelperFactory', 'FACTORYNAME'), sf('JcStoreTagWorkFlowHelperFactory', 'CLASSNAME'), l_propertiesHashMap, l_pageContext]))]).

