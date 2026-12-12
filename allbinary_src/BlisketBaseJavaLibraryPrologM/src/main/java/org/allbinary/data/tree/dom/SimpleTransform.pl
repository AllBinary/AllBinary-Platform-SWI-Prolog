% Generated Code Do Not Modify

jclass('JcSimpleTransform', 'JObject', [], [f_xsltFilePath = null, f_dataFilePath = null], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcSimpleTransform', s, jclinit, [],
    [nop]).

    
jmethod('JcSimpleTransform', s, jnew, [l_xsltFilePath, l_dataFilePath],
    [ret(alloc('JcSimpleTransform', jinit_JcSimpleTransform, [l_xsltFilePath, l_dataFilePath], false))]).

jmethod('JcSimpleTransform', i, jinit_JcSimpleTransform, [l_xsltFilePath, l_dataFilePath],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_xsltFilePath), l_xsltFilePath),
        set(fld(this, f_dataFilePath), l_dataFilePath)]).

    
jmethod('JcSimpleTransform', i, jm_transform, [],
    [nop,
        local(l_inputStream, new('JcAbFileLocalInputStream', [scall('JcAbFile', jm_createAbFileFromAbPath, [fld(this, f_xsltFilePath)])])),
        local(l_document, scall('JcDomDocumentHelper', jm_create, [new('JcAbFileLocalInputStream', [scall('JcAbFile', jm_createAbFileFromAbPath, [fld(this, f_dataFilePath)])])])),
        local(l_result, send(scall('JcXslHelper', jm_getInstance, []), jm_translate, [new('JcStreamSource', [l_inputStream]), new('JcStreamSource', [new('JcStringBufferInputStream', [scall('JcXmlDocumentHelper', jm_toString, [l_document])])])])),
        ret(l_result)]).

