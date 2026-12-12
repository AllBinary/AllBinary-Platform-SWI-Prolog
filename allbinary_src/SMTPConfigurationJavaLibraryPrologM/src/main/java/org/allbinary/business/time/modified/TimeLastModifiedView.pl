% Generated Code Do Not Modify

jclass('JcTimeLastModifiedView', 'JObject', ['JcDomNodeInterface'], [f_timeLastModified = null], [], 'org.allbinary.business.time.modified', class).

jmethod('JcTimeLastModifiedView', s, jclinit, [],
    [nop]).

    
jmethod('JcTimeLastModifiedView', s, jnew, [l_timeLastModified],
    [ret(alloc('JcTimeLastModifiedView', jinit_JcTimeLastModifiedView, [l_timeLastModified], false))]).

jmethod('JcTimeLastModifiedView', i, jinit_JcTimeLastModifiedView, [l_timeLastModified],
    [ret(overload(this, [jinit_JcTimeLastModifiedView__1, jinit_JcTimeLastModifiedView__2], [['L:JcTimeLastModified'], ['L:JcNode']], [l_timeLastModified]))]).

jmethod('JcTimeLastModifiedView', i, jinit_JcTimeLastModifiedView__1, [l_timeLastModified],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setTimeLastModified, [l_timeLastModified]))]).

    
jmethod('JcTimeLastModifiedView', i, jinit_JcTimeLastModifiedView__2, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setTimeLastModified, [new('JcTimeLastModified', [scall('JcDomNodeHelper', jm_getTextNodeValue, [l_node])])]))]).

    
jmethod('JcTimeLastModifiedView', i, jm_toXmlNode, [l_document],
    [nop,
        ret(scall('JcModDomHelper', jm_createTextNode, [l_document, fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED), send(send(this, jm_getTimeLastModified, []), jm_toString, [])]))]).

    
jmethod('JcTimeLastModifiedView', i, jm_getTimeLastModified, [],
    [nop,
        ret(fld(this, f_timeLastModified))]).

    
jmethod('JcTimeLastModifiedView', i, jm_setTimeLastModified, [l_timeLastModified],
    [nop,
        set(fld(this, f_timeLastModified), l_timeLastModified)]).

