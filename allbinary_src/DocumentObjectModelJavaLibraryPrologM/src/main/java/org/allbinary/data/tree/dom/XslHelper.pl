% Generated Code Do Not Modify

jclass('JcXslHelper', 'JObject', [], [], ['instance' = null], 'org.allbinary.data.tree.dom', class).

jmethod('JcXslHelper', s, jclinit, [],
    [nop,
        set(sf('JcXslHelper', 'instance'), new('JcXslHelper', []))]).

    
jmethod('JcXslHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcXslHelper', 'instance'))]).

    
jmethod('JcXslHelper', s, jnew, [],
    [ret(alloc('JcXslHelper', jinit_JcXslHelper, [], false))]).

jmethod('JcXslHelper', i, jinit_JcXslHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcXslHelper', i, jm_translate, [l_xsltStreamSource, l_xmlStreamSource, l_streamResult],
    [ret(overload(this, [jm_translate__1, jm_translate__2], [['L:JcStreamSource', 'L:JcStreamSource', 'L:JcStreamResult'], ['L:JcURIResolver', 'L:JcStreamSource', 'L:JcStreamSource']], [l_xsltStreamSource, l_xmlStreamSource, l_streamResult]))]).

jmethod('JcXslHelper', i, jm_translate__1, [l_xsltStreamSource, l_xmlStreamSource, l_streamResult],
    [nop,
        try([
            local(l_transformerFactory, scall('JcTransformerFactory', jm_newInstance, [])),
            local(l_transformer, send(l_transformerFactory, jm_newTransformer, [l_xsltStreamSource])),
            do(send(l_transformer, jm_transform, [l_xmlStreamSource, l_streamResult])),
            ret(send(l_streamResult, jm_getOutputStream, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcXslHelper', i, jm_translate, [l_resolver, l_xsltStreamSource, l_xmlStreamSource, l_streamResult],
    [nop,
        try([
            local(l_tFactory, scall('JcTransformerFactory', jm_newInstance, [])),
            do(send(l_tFactory, jm_setURIResolver, [l_resolver])),
            local(l_transformer, send(l_tFactory, jm_newTransformer, [l_xsltStreamSource])),
            do(send(l_transformer, jm_transform, [l_xmlStreamSource, l_streamResult])),
            ret(send(l_streamResult, jm_getOutputStream, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcXslHelper', i, jm_translateTemplate, [l_templates, l_xmlStreamSource],
    [nop,
        try([
            local(l_outputStream, new('JcByteArrayOutputStream', [])),
            local(l_streamResult, new('JcStreamResult', [l_outputStream])),
            do(send(send(l_templates, jm_newTransformer, []), jm_transform, [l_xmlStreamSource, l_streamResult])),
            ret(send(send(l_streamResult, jm_getOutputStream, []), jm_toString, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcXslHelper', i, jm_translate, [l_xsltStreamSource, l_xmlDocument],
    [ret(overload(this, [jm_translate__1, jm_translate__2], [['L:JcStreamSource', 'L:JcDocument'], ['L:JcStreamSource', 'L:JcStreamSource']], [l_xsltStreamSource, l_xmlDocument]))]).

jmethod('JcXslHelper', i, jm_translate__1, [l_xsltStreamSource, l_xmlDocument],
    [nop,
        try([
            local(l_outputStream, new('JcByteArrayOutputStream', [])),
            ret(send(send(this, jm_translate, [l_xsltStreamSource, new('JcStreamSource', [new('JcStringBufferInputStream', [scall('JcXmlDocumentHelper', jm_toString, [l_xmlDocument])])]), new('JcStreamResult', [l_outputStream])]), jm_toString, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcXslHelper', i, jm_translate__2, [l_xsltStreamSource, l_xmlStreamSource],
    [nop,
        try([
            local(l_outputStream, new('JcByteArrayOutputStream', [])),
            ret(send(send(this, jm_translate, [l_xsltStreamSource, l_xmlStreamSource, new('JcStreamResult', [l_outputStream])]), jm_toString, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcXslHelper', i, jm_translate__2, [l_resolver, l_xsltStreamSource, l_xmlStreamSource],
    [nop,
        try([
            local(l_outputStream, new('JcByteArrayOutputStream', [])),
            ret(send(send(this, jm_translate, [l_resolver, l_xsltStreamSource, l_xmlStreamSource, new('JcStreamResult', [l_outputStream])]), jm_toString, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcXslHelper', i, jm_export, [l_outputFile, l_xsltFilePath, l_xmlDocument],
    [nop,
        try([
            do(send(l_outputFile, jm_createNewFile, [])),
            do(send(this, jm_translate, [new('JcStreamSource', [l_xsltFilePath]), new('JcStreamSource', [new('JcStringBufferInputStream', [scall('JcXmlDocumentHelper', jm_toString, [l_xmlDocument])])]), new('JcStreamResult', [l_outputFile])]))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

