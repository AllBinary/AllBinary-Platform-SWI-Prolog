% Generated Code Do Not Modify

jclass('JcWorkAreaDom', 'JObject', [], [f_name = null, f_canvasNodeList = null], ['WORKAREA' = null, 'NAME' = null, 'FRAMES' = null], 'org.allbinary.graphics.j2me.workarea', class).

jmethod('JcWorkAreaDom', s, jclinit, [],
    [nop,
        set(sf('JcWorkAreaDom', 'WORKAREA'), "workArea"),
        set(sf('JcWorkAreaDom', 'NAME'), "name"),
        set(sf('JcWorkAreaDom', 'FRAMES'), "frames")]).

    
jmethod('JcWorkAreaDom', s, jnew, [l_document],
    [ret(alloc('JcWorkAreaDom', jinit_JcWorkAreaDom, [l_document], false))]).

jmethod('JcWorkAreaDom', i, jinit_JcWorkAreaDom, [l_document],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_workAreaNodeList, send(l_document, jm_getElementsByTagName, [sf('JcWorkAreaDom', 'WORKAREA')])),
        if(ne(l_workAreaNodeList, null), [
            local(l_numberOfworkAreas, send(l_workAreaNodeList, jm_getLength, [])),
            if(eq(l_numberOfworkAreas, 1), [
                local(l_numberOfNodes, send(l_workAreaNodeList, jm_getLength, [])),
                local(l_nameNode, send(scall('JcDomHelper', jm_getInstance, []), jm_searchNodeList, [sf('JcWorkAreaDom', 'NAME'), send(send(l_workAreaNodeList, jm_item, [0]), jm_getChildNodes, [])])),
                local(l_nameTextNode, send(l_nameNode, jm_getFirstChild, [])),
                set(fld(this, f_name), send(l_nameTextNode, jm_getNodeValue, []))], [
                throw(new('JcException', [cat(str("Wrong Number of WorkAreas: "), str(l_numberOfworkAreas))]))]),
            set(fld(this, f_canvasNodeList), send(scall('JcDomHelper', jm_getInstance, []), jm_getChildrenWithoutTextNodes, [sf('JcWorkAreaDom', 'FRAMES'), send(send(l_workAreaNodeList, jm_item, [0]), jm_getChildNodes, [])]))], [
            throw(new('JcException', ["workArea Node Not Found"]))])]).

    
jmethod('JcWorkAreaDom', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcWorkAreaDom', i, jm_getCanvasNodes, [],
    [nop,
        ret(fld(this, f_canvasNodeList))]).

