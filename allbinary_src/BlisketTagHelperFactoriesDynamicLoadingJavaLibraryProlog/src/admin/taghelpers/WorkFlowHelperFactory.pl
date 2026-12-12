% Generated Code Do Not Modify

jclass('JcWorkFlowHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcWorkFlowHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcWorkFlowHelperFactory', 'CLASSNAME'), "admin.taghelpers.WorkFlowHelper"),
        set(sf('JcWorkFlowHelperFactory', 'FACTORYNAME'), "WorkFlowHelperFactory")]).

    
jmethod('JcWorkFlowHelperFactory', s, jnew, [],
    [ret(alloc('JcWorkFlowHelperFactory', jinit_JcWorkFlowHelperFactory, [], false))]).

jmethod('JcWorkFlowHelperFactory', i, jinit_JcWorkFlowHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcWorkFlowHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcWorkFlowHelperFactory', 'FACTORYNAME'), sf('JcWorkFlowHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

