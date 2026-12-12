% Generated Code Do Not Modify

jclass('JcUserConfigurationDomDocumentMapping', 'JObject', ['JcDomDocumentMappingInterface'], [f_userConfigurationInterface = null], [], 'org.allbinary.business.user.modules.configuration', class).

jmethod('JcUserConfigurationDomDocumentMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcUserConfigurationDomDocumentMapping', s, jnew, [l_userConfigurationInterface],
    [ret(alloc('JcUserConfigurationDomDocumentMapping', jinit_JcUserConfigurationDomDocumentMapping, [l_userConfigurationInterface], false))]).

jmethod('JcUserConfigurationDomDocumentMapping', i, jinit_JcUserConfigurationDomDocumentMapping, [l_userConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_userConfigurationInterface), l_userConfigurationInterface)]).

    
jmethod('JcUserConfigurationDomDocumentMapping', i, jm_toXmlDoc, [],
    [nop,
        local(l_document, scall('JcDomDocumentHelper', jm_create, [])),
        local(l_node, send(new('JcUserConfigurationView', [fld(this, f_userConfigurationInterface)]), jm_toXmlNode, [l_document])),
        do(send(l_document, jm_appendChild, [l_node])),
        ret(l_document)]).

    
jmethod('JcUserConfigurationDomDocumentMapping', i, jm_toDomDocumentString, [],
    [nop,
        ret(scall('JcXmlDocumentHelper', jm_toString, [send(this, jm_toXmlDoc, [])]))]).

