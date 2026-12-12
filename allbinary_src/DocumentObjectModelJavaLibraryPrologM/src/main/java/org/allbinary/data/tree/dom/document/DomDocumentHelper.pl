% Generated Code Do Not Modify

jclass('JcDomDocumentHelper', 'JObject', [], [], [], 'org.allbinary.data.tree.dom.document', class).

jmethod('JcDomDocumentHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcDomDocumentHelper', s, jnew, [],
    [ret(alloc('JcDomDocumentHelper', jinit_JcDomDocumentHelper, [], false))]).

jmethod('JcDomDocumentHelper', i, jinit_JcDomDocumentHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDomDocumentHelper', s, jm_init, [],
    [nop,
        local(l_commonPhoneStrings, scall('JcCommonPhoneStrings', jm_getInstance, [])),
        do(scall('JcSystem', jm_setProperty, ["jdk.xml.maxElementDepth", fld(l_commonPhoneStrings, f_ZERO)])),
        do(scall('JcSystem', jm_setProperty, ["jdk.xml.xpathExprOpLimit", fld(l_commonPhoneStrings, f_ZERO)])),
        do(scall('JcSystem', jm_setProperty, ["jdk.xml.xpathTotalOpLimit", fld(l_commonPhoneStrings, f_ZERO)])),
        local(l_LIMIT, "500000"),
        do(scall('JcSystem', jm_setProperty, ["jdk.xml.maxGeneralEntitySizeLimit", l_LIMIT])),
        do(scall('JcSystem', jm_setProperty, ["jdk.xml.totalEntitySizeLimit", l_LIMIT]))]).

    
jmethod('JcDomDocumentHelper', s, jm_create, [],
    [nop,
        try([
            local(l_factory, scall('JcDocumentBuilderFactory', jm_newInstance, [])),
            local(l_builder, send(l_factory, jm_newDocumentBuilder, [])),
            local(l_document, send(l_builder, jm_newDocument, [])),
            ret(l_document)], [c(['JcException'], l_e, [
            ret(null)])], none)]).

    
jmethod('JcDomDocumentHelper', s, jm_create, [l_inputStream],
    [ret(overload(static('JcDomDocumentHelper'), [jm_create__1, jm_create__2], [['L:JcInputStream'], ['T']], [l_inputStream]))]).

jmethod('JcDomDocumentHelper', s, jm_create__1, [l_inputStream],
    [nop,
        try([
            local(l_factory, scall('JcDocumentBuilderFactory', jm_newInstance, [])),
            local(l_builder, send(l_factory, jm_newDocumentBuilder, [])),
            local(l_document, send(l_builder, jm_parse, [l_inputStream])),
            ret(l_document)], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcDomDocumentHelper', s, jm_create__2, [l_xmlString],
    [nop,
        try([
            local(l_factory, scall('JcDocumentBuilderFactory', jm_newInstance, [])),
            local(l_builder, send(l_factory, jm_newDocumentBuilder, [])),
            local(l_document, send(l_builder, jm_parse, [new('JcStringBufferInputStream', [l_xmlString])])),
            ret(l_document)], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

