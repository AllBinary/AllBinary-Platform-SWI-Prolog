% Generated Code Do Not Modify

jclass('JcXmlDocumentHelper', 'JObject', [], [f_logUtil = null, f_INDENT_NUMBER = null, f_indent = 0, f_ignoreDeclaration = false], ['instance' = null], 'org.allbinary.data.tree.dom.document', class).

jmethod('JcXmlDocumentHelper', s, jclinit, [],
    [nop,
        set(sf('JcXmlDocumentHelper', 'instance'), new('JcXmlDocumentHelper', []))]).

    
jmethod('JcXmlDocumentHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcXmlDocumentHelper', 'instance'))]).

    
jmethod('JcXmlDocumentHelper', s, jnew, [],
    [ret(alloc('JcXmlDocumentHelper', jinit_JcXmlDocumentHelper, [], false))]).

jmethod('JcXmlDocumentHelper', i, jinit_JcXmlDocumentHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_INDENT_NUMBER), "indent-number"),
        do(send(this, jm_init, [4, true]))]).

    
jmethod('JcXmlDocumentHelper', i, jm_init, [l_indent, l_ignoreDeclaration],
    [nop,
        set(fld(this, f_indent), l_indent),
        set(fld(this, f_ignoreDeclaration), l_ignoreDeclaration)]).

    
jmethod('JcXmlDocumentHelper', i, jm_createTransformer, [l_indent, l_ignoreDeclaration],
    [nop,
        local(l_booleanFactory, scall('JcBooleanFactory', jm_getInstance, [])),
        local(l_transformerFactory, scall('JcTransformerFactory', jm_newInstance, [])),
        do(send(l_transformerFactory, jm_setAttribute, [fld(this, f_INDENT_NUMBER), l_indent])),
        local(l_transformer, send(l_transformerFactory, jm_newTransformer, [])),
        do(send(l_transformer, jm_setOutputProperty, [sf('JcOutputKeys', 'ENCODING'), fld(scall('JcCharacterSetData', jm_getInstance, []), f_UTF_8)])),
        do(send(l_transformer, jm_setOutputProperty, [sf('JcOutputKeys', 'OMIT_XML_DECLARATION'), cond(l_ignoreDeclaration, fld(l_booleanFactory, f_YES), fld(l_booleanFactory, f_NO))])),
        do(send(l_transformer, jm_setOutputProperty, [sf('JcOutputKeys', 'INDENT'), fld(l_booleanFactory, f_YES)])),
        ret(l_transformer)]).

    
jmethod('JcXmlDocumentHelper', i, jm_createTransformer, [],
    [nop,
        local(l_currentIndent, 0),
        local(l_currentIgnoreDeclaration, false),
        block([do(this), 
            set(l_currentIndent, fld(this, f_indent)),
            set(l_currentIgnoreDeclaration, fld(this, f_ignoreDeclaration))]),
        ret(send(this, jm_createTransformer, [l_currentIndent, l_currentIgnoreDeclaration]))]).

    
jmethod('JcXmlDocumentHelper', i, jm_format, [l_xmlString],
    [nop,
        ret(send(this, jm_formatWithTransformer, [l_xmlString, send(this, jm_createTransformer, [])]))]).

    
jmethod('JcXmlDocumentHelper', i, jm_formatWithTransformer, [l_xmlString, l_transformer],
    [nop,
        local(l_src, new('JcInputSource', [new('JcStringReader', [l_xmlString])])),
        local(l_document, send(send(scall('JcDocumentBuilderFactory', jm_newInstance, []), jm_newDocumentBuilder, []), jm_parse, [l_src])),
        local(l_out, new('JcStringWriter', [])),
        do(send(l_transformer, jm_transform, [new('JcDOMSource', [l_document]), new('JcStreamResult', [l_out])])),
        ret(send(l_out, jm_toString, []))]).

    
jmethod('JcXmlDocumentHelper', s, jm_toString, [l_document],
    [nop,
        try([
            local(l_domSource, new('JcDOMSource', [l_document])),
            local(l_byteArrayOutputStream, new('JcByteArrayOutputStream', [])),
            local(l_streamResult, new('JcStreamResult', [l_byteArrayOutputStream])),
            local(l_copyTransformerFactory, scall('JcTransformerFactory', jm_newInstance, [])),
            local(l_copyTransformer, send(l_copyTransformerFactory, jm_newTransformer, [])),
            do(send(l_copyTransformer, jm_transform, [l_domSource, l_streamResult])),
            ret(send(l_byteArrayOutputStream, jm_toString, []))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

