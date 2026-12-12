% Generated Code Do Not Modify

jclass('JcBasicStoreWorkFlow', 'JcBasicWorkFlow', ['JcStoreWorkFlowInterface'], [], [], 'workflows.template.data', class).

jmethod('JcBasicStoreWorkFlow', s, jclinit, [],
    [nop,
        do(scall('JcBasicWorkFlow', jclinit, []))]).

    
jmethod('JcBasicStoreWorkFlow', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcBasicStoreWorkFlow', jinit_JcBasicStoreWorkFlow, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcBasicStoreWorkFlow', i, jinit_JcBasicStoreWorkFlow, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcBasicWorkFlow', jinit_JcBasicWorkFlow, [l_propertiesHashMap, l_pageContext]))]).

    
jmethod('JcBasicStoreWorkFlow', i, jm_getStoreName, [],
    [nop,
        ret(send(send(this, jm_getPropertiesHashMap, []), jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]))]).

