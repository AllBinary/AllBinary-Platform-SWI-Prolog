% Generated Code Do Not Modify

jclass('JcTimeCreatedView', 'JObject', ['JcDomNodeInterface'], [f_timeCreated = null], [], 'org.allbinary.business.time.created', class).

jmethod('JcTimeCreatedView', s, jclinit, [],
    [nop]).

    
jmethod('JcTimeCreatedView', s, jnew, [l_timeCreated],
    [ret(alloc('JcTimeCreatedView', jinit_JcTimeCreatedView, [l_timeCreated], false))]).

jmethod('JcTimeCreatedView', i, jinit_JcTimeCreatedView, [l_timeCreated],
    [ret(overload(this, [jinit_JcTimeCreatedView__1, jinit_JcTimeCreatedView__2], [['L:JcTimeCreated'], ['L:JcNode']], [l_timeCreated]))]).

jmethod('JcTimeCreatedView', i, jinit_JcTimeCreatedView__1, [l_timeCreated],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setTimeCreated, [l_timeCreated]))]).

    
jmethod('JcTimeCreatedView', i, jinit_JcTimeCreatedView__2, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setTimeCreated, [new('JcTimeCreated', [scall('JcDomNodeHelper', jm_getTextNodeValue, [l_node])])]))]).

    
jmethod('JcTimeCreatedView', i, jm_toXmlNode, [l_document],
    [nop,
        ret(scall('JcModDomHelper', jm_createTextNode, [l_document, fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED), send(send(this, jm_getTimeCreated, []), jm_toString, [])]))]).

    
jmethod('JcTimeCreatedView', i, jm_getTimeCreated, [],
    [nop,
        ret(fld(this, f_timeCreated))]).

    
jmethod('JcTimeCreatedView', i, jm_setTimeCreated, [l_timeCreated],
    [nop,
        set(fld(this, f_timeCreated), l_timeCreated)]).

