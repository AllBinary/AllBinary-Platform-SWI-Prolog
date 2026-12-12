% Generated Code Do Not Modify

jclass('JcWorkFlowData', 'JObject', [], [f_WORKFLOWS = null, f_WORKFLOW = null, f_NAME = null, f_DATA = null], ['instance' = null], 'org.allbinary.logic.control.workflow', class).

jmethod('JcWorkFlowData', s, jclinit, [],
    [nop,
        set(sf('JcWorkFlowData', 'instance'), new('JcWorkFlowData', []))]).

    
jmethod('JcWorkFlowData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWorkFlowData', 'instance'))]).

    
jmethod('JcWorkFlowData', s, jnew, [],
    [ret(alloc('JcWorkFlowData', jinit_JcWorkFlowData, [], false))]).

jmethod('JcWorkFlowData', i, jinit_JcWorkFlowData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_WORKFLOWS), "WORKFLOWS"),
        set(fld(this, f_WORKFLOW), "WORKFLOW"),
        set(fld(this, f_NAME), "WORKFLOW_NAME"),
        set(fld(this, f_DATA), "WORKFLOW_DATA")]).

