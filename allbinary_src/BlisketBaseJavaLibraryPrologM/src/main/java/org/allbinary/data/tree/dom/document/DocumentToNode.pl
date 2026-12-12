% Generated Code Do Not Modify

jclass('JcDocumentToNode', 'JObject', [], [], ['XMLROOT' = null, 'XMLROOTSTART' = null, 'XMLROOTEND' = null, 'XMLJSPROOTSTART' = null, 'XMLEND' = null, 'XMLJSPROOTENDSTART' = null], 'org.allbinary.data.tree.dom.document', class).

jmethod('JcDocumentToNode', s, jclinit, [],
    [nop,
        set(sf('JcDocumentToNode', 'XMLROOT'), jesc("<?xml version=\\\"1.0\\\" encoding=\\\"UTF-8\\\"?>")),
        set(sf('JcDocumentToNode', 'XMLROOTSTART'), "<?xml"),
        set(sf('JcDocumentToNode', 'XMLROOTEND'), "?>"),
        set(sf('JcDocumentToNode', 'XMLJSPROOTSTART'), "<jsp:root"),
        set(sf('JcDocumentToNode', 'XMLEND'), ">"),
        set(sf('JcDocumentToNode', 'XMLJSPROOTENDSTART'), "</jsp:root")]).

    
jmethod('JcDocumentToNode', s, jnew, [],
    [ret(alloc('JcDocumentToNode', jinit_JcDocumentToNode, [], false))]).

jmethod('JcDocumentToNode', i, jinit_JcDocumentToNode, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDocumentToNode', s, jm_convertDocumentToNodeString, [l_documentString],
    [nop,
        set(l_documentString, scall('JcDocumentToNode', jm_remove, [l_documentString, sf('JcDocumentToNode', 'XMLJSPROOTSTART'), sf('JcDocumentToNode', 'XMLEND')])),
        set(l_documentString, scall('JcDocumentToNode', jm_remove, [l_documentString, sf('JcDocumentToNode', 'XMLJSPROOTENDSTART'), sf('JcDocumentToNode', 'XMLEND')])),
        local(l_replaceXmlRoot, new('JcReplace', [sf('JcDocumentToNode', 'XMLROOT'), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        ret(send(l_replaceXmlRoot, jm_all, [l_documentString]))]).

    
jmethod('JcDocumentToNode', s, jm_removeXmlDefinitionFromDocumentString, [l_documentString],
    [nop,
        ret(scall('JcDocumentToNode', jm_remove, [l_documentString, sf('JcDocumentToNode', 'XMLROOTSTART'), sf('JcDocumentToNode', 'XMLROOTEND')]))]).

    
jmethod('JcDocumentToNode', s, jm_remove, [l_documentString, l_start, l_end],
    [nop,
        local(l_startIndex, 0),
        while(ne(asg(l_startIndex, send(l_documentString, jm_indexOf, [l_start])), neg(i, 1)), [
            if(cmp(ge, l_startIndex, 0), [
                local(l_endIndex, send(l_documentString, jm_indexOf, [l_end, l_startIndex])),
                if(cmp(ge, l_endIndex, 0), [
                    local(l_startString, send(l_documentString, jm_substring, [0, l_startIndex])),
                    local(l_resultString, send(l_documentString, jm_substring, [bin(i, add, l_endIndex, 1)])),
                    ret(cat(str(l_startString), str(l_resultString)))], [])], [])]),
        ret(l_documentString)]).

