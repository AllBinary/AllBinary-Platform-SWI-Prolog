% Generated Code Do Not Modify

jclass('JcContextConfigurationDomDocumentMapping', 'JObject', ['JcDomDocumentMappingInterface'], [f_contextConfigurationInterface = null], [], 'org.allbinary.business.context.configuration', class).

jmethod('JcContextConfigurationDomDocumentMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcContextConfigurationDomDocumentMapping', s, jnew, [l_contextConfigurationInterface],
    [ret(alloc('JcContextConfigurationDomDocumentMapping', jinit_JcContextConfigurationDomDocumentMapping, [l_contextConfigurationInterface], false))]).

jmethod('JcContextConfigurationDomDocumentMapping', i, jinit_JcContextConfigurationDomDocumentMapping, [l_contextConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_contextConfigurationInterface), l_contextConfigurationInterface)]).

    
jmethod('JcContextConfigurationDomDocumentMapping', i, jm_toXmlDoc, [],
    [nop,
        local(l_document, scall('JcDomDocumentHelper', jm_create, [])),
        local(l_node, send(new('JcContextConfigurationView', [fld(this, f_contextConfigurationInterface)]), jm_toXmlNode, [l_document])),
        do(send(l_document, jm_appendChild, [l_node])),
        ret(l_document)]).

    
jmethod('JcContextConfigurationDomDocumentMapping', i, jm_toDomDocumentString, [],
    [nop,
        ret(scall('JcXmlDocumentHelper', jm_toString, [send(this, jm_toXmlDoc, [])]))]).

