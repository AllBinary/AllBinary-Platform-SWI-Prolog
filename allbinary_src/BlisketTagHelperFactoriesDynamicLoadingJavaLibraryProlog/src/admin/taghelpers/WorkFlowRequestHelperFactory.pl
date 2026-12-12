% Generated Code Do Not Modify

jclass('JcWorkFlowRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcWorkFlowRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcWorkFlowRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.WorkFlowHelper"),
        set(sf('JcWorkFlowRequestHelperFactory', 'FACTORYNAME'), "WorkFlowHelperFactory")]).

    
jmethod('JcWorkFlowRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcWorkFlowRequestHelperFactory', jinit_JcWorkFlowRequestHelperFactory, [], false))]).

jmethod('JcWorkFlowRequestHelperFactory', i, jinit_JcWorkFlowRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcWorkFlowRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcWorkFlowRequestHelperFactory', 'FACTORYNAME'), sf('JcWorkFlowRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

