% Generated Code Do Not Modify

jclass('JcRequestWorkFlowFactory', 'JObject', [], [], [], 'org.allbinary.logic.control.workflow', class).

jmethod('JcRequestWorkFlowFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcRequestWorkFlowFactory', s, jnew, [],
    [ret(alloc('JcRequestWorkFlowFactory', jinit_JcRequestWorkFlowFactory, [], false))]).

jmethod('JcRequestWorkFlowFactory', i, jinit_JcRequestWorkFlowFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRequestWorkFlowFactory', s, jm_getInstance, [l_request, l_response, l_servletConfig, l_servletContext],
    [nop,
        local(l_httpRequest, l_request),
        local(l_requestCommand, send(l_httpRequest, jm_getPathInfo, [])),
        local(l_index, send(l_requestCommand, jm_indexOf, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        local(l_storeName, send(l_requestCommand, jm_substring, [0, l_index])),
        local(l_requestName, send(l_requestCommand, jm_substring, [l_index, send(l_requestCommand, jm_length, [])])),
        ret(send(send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), jm_get, [l_requestName, l_storeName]))]).

    
jmethod('JcRequestWorkFlowFactory', s, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        local(l_workFlowName, send(send(l_pageContext, jm_getRequest, []), jm_getParameter, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME)])),
        local(l_weblisketSession, new('JcWeblisketSession', [l_hashMap, l_pageContext])),
        local(l_storeName, send(l_weblisketSession, jm_getStoreName, [])),
        ret(send(send(scall('JcWorkFlowEntityFactory', jm_getInstance, []), jm_create2, []), jm_get, [l_workFlowName, l_storeName]))]).

