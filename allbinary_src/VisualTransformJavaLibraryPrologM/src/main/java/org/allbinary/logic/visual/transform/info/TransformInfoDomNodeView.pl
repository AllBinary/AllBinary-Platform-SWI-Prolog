% Generated Code Do Not Modify

jclass('JcTransformInfoDomNodeView', 'JcTransformInfoDomNode', ['JcDomNodeInterface'], [], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoDomNodeView', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoDomNode', jclinit, []))]).

    
jmethod('JcTransformInfoDomNodeView', s, jnew, [l_transformInfoInterface, l_mapping],
    [ret(alloc('JcTransformInfoDomNodeView', jinit_JcTransformInfoDomNodeView, [l_transformInfoInterface, l_mapping], false))]).

jmethod('JcTransformInfoDomNodeView', i, jinit_JcTransformInfoDomNodeView, [l_transformInfoInterface, l_mapping],
    [ret(overload(this, [jinit_JcTransformInfoDomNodeView__1, jinit_JcTransformInfoDomNodeView__2], [['L:JcTransformInfoInterface', 'T'], ['T', 'T']], [l_transformInfoInterface, l_mapping]))]).

jmethod('JcTransformInfoDomNodeView', i, jinit_JcTransformInfoDomNodeView__1, [l_transformInfoInterface, l_mapping],
    [nop,
        do(nv(this, 'JcTransformInfoDomNode', jinit_JcTransformInfoDomNode, [l_transformInfoInterface, l_mapping]))]).

    
jmethod('JcTransformInfoDomNodeView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcTransformInfoDomNodeView', jinit_JcTransformInfoDomNodeView, [l_transformInfoInterface], false))]).

jmethod('JcTransformInfoDomNodeView', i, jinit_JcTransformInfoDomNodeView, [l_transformInfoInterface],
    [ret(overload(this, [jinit_JcTransformInfoDomNodeView__1, jinit_JcTransformInfoDomNodeView__2], [['L:JcTransformInfoInterface'], ['T']], [l_transformInfoInterface]))]).

jmethod('JcTransformInfoDomNodeView', i, jinit_JcTransformInfoDomNodeView__1, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcTransformInfoDomNode', jinit_JcTransformInfoDomNode, [l_transformInfoInterface]))]).

    
jmethod('JcTransformInfoDomNodeView', i, jinit_JcTransformInfoDomNodeView__2, [l_name, l_mappedName],
    [nop,
        do(nv(this, 'JcTransformInfoDomNode', jinit_JcTransformInfoDomNode, [l_name, l_mappedName]))]).

    
jmethod('JcTransformInfoDomNodeView', i, jinit_JcTransformInfoDomNodeView__2, [l_name],
    [nop,
        do(nv(this, 'JcTransformInfoDomNode', jinit_JcTransformInfoDomNode, [l_name, null]))]).

    
jmethod('JcTransformInfoDomNodeView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_transformInfoData, scall('JcTransformInfoData', jm_getInstance, [])),
        local(l_subViewNode, send(l_document, jm_createElement, [fld(l_transformInfoData, f_NAME)])),
        local(l_viewNameAttr, send(l_document, jm_createAttribute, [fld(l_transformInfoData, f_NAME)])),
        do(send(l_viewNameAttr, jm_setValue, [send(send(this, jm_getTransformInfoInterface, []), jm_getName, [])])),
        local(l_componentNodeAttributes, send(l_subViewNode, jm_getAttributes, [])),
        do(send(l_componentNodeAttributes, jm_setNamedItem, [l_viewNameAttr])),
        if(ne(send(this, jm_getMappedName, []), null), [
            local(l_mappedNameAttr, send(l_document, jm_createAttribute, [fld(l_transformInfoData, f_MAPPED)])),
            do(send(l_mappedNameAttr, jm_setValue, [send(this, jm_getMappedName, [])])),
            do(send(l_componentNodeAttributes, jm_setNamedItem, [l_mappedNameAttr]))], []),
        ret(l_subViewNode)]).

