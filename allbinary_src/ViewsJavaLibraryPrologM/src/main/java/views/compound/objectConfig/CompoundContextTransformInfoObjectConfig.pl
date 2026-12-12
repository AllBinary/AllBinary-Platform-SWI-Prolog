% Generated Code Do Not Modify

jclass('JcCompoundContextTransformInfoObjectConfig', 'JcGenericStoreTransformInfoObjectConfig', [], [f_logUtil_CompoundContextTransformInfoObjectConfig = null], [], 'views.compound.objectConfig', class).

jmethod('JcCompoundContextTransformInfoObjectConfig', s, jclinit, [],
    [nop,
        do(scall('JcGenericStoreTransformInfoObjectConfig', jclinit, []))]).

    
jmethod('JcCompoundContextTransformInfoObjectConfig', s, jnew, [l_abeClientInformation, l_transformInfoInterface],
    [ret(alloc('JcCompoundContextTransformInfoObjectConfig', jinit_JcCompoundContextTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface], false))]).

jmethod('JcCompoundContextTransformInfoObjectConfig', i, jinit_JcCompoundContextTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcGenericStoreTransformInfoObjectConfig', jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface])),
        set(fld(this, f_logUtil_CompoundContextTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCompoundContextTransformInfoObjectConfig', s, jnew, [l_abeClientInformation, l_transformInfoInterface, l_document],
    [ret(alloc('JcCompoundContextTransformInfoObjectConfig', jinit_JcCompoundContextTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_document], false))]).

jmethod('JcCompoundContextTransformInfoObjectConfig', i, jinit_JcCompoundContextTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_document],
    [nop,
        do(nv(this, 'JcGenericStoreTransformInfoObjectConfig', jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_document])),
        set(fld(this, f_logUtil_CompoundContextTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setDocument, [send(this, jm_generate, [send(this, jm_toXmlDoc, [])])]))]).

    
jmethod('JcCompoundContextTransformInfoObjectConfig', s, jnew, [l_abeClientInformation, l_transformInfoInterface, l_name, l_type],
    [ret(alloc('JcCompoundContextTransformInfoObjectConfig', jinit_JcCompoundContextTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_name, l_type], false))]).

jmethod('JcCompoundContextTransformInfoObjectConfig', i, jinit_JcCompoundContextTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_name, l_type],
    [nop,
        do(nv(this, 'JcGenericStoreTransformInfoObjectConfig', jinit_JcGenericStoreTransformInfoObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_name, l_type])),
        set(fld(this, f_logUtil_CompoundContextTransformInfoObjectConfig), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setDocument, [send(this, jm_generate, [send(this, jm_toXmlDoc, [])])]))]).

    
jmethod('JcCompoundContextTransformInfoObjectConfig', i, jm_get, [],
    [nop,
        local(l_storeName, send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])),
        local(l_httpTransformInfoInterface, send(this, jm_getTransformInfoInterface, [])),
        local(l_templateNameOverride, send(scall('JcStringUtil', jm_getInstance, []), jm_getNonNull, [send(send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), jm_get, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_PARTIAL)])])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [l_storeName])),
        do(send(l_stringBuffer, jm_append, [l_templateNameOverride])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [sf('JcRootTransformInfoData', 'NAME')])),
        local(l_rootComponentInterface, send(scall('JcTransformFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), send(l_stringBuffer, jm_toString, []), send(this, jm_getTransformInfoInterface, [])])),
        local(l_viewVector, send(this, jm_getTransformDomNodes, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_CompoundContextTransformInfoObjectConfig), jm_putF, [cat(str("Root View Called with: "), str(send(l_viewVector, jm_size, []))), this, "get(transformInfoInterface)"]))], []),
        local(l_rootView, send(l_rootComponentInterface, jm_view, [])),
        local(l_startXMLHeader, jesc("<xsl:text disable-output-escaping=\\\"yes\\\" ><![CDATA[")),
        local(l_endXMLHeader, "]]></xsl:text>"),
        local(l_size, send(l_viewVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_objectConfigTransformInfoDomNode, send(l_viewVector, jm_get, [l_index])),
            local(l_templateKey, send(l_objectConfigTransformInfoDomNode, jm_getReplaceKey, [])),
            local(l_componentInterface, send(scall('JcTransformFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), send(send(l_objectConfigTransformInfoDomNode, jm_getTransformInfoInterface, []), jm_getName, []), send(this, jm_getTransformInfoInterface, [])])),
            local(l_replacementViewString, send(l_componentInterface, jm_view, [])),
            set(l_replacementViewString, scall('JcDocumentToNode', jm_convertDocumentToNodeString, [l_replacementViewString])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, [l_startXMLHeader])),
            do(send(l_stringBuffer, jm_append, [l_replacementViewString])),
            do(send(l_stringBuffer, jm_append, [l_endXMLHeader])),
            local(l_templateValue, send(l_stringBuffer, jm_toString, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, ["Replacing: "])),
                do(send(l_stringBuffer, jm_append, [l_templateKey])),
                do(send(l_stringBuffer, jm_append, [" with "])),
                do(send(l_stringBuffer, jm_append, [l_templateValue])),
                do(send(fld(this, f_logUtil_CompoundContextTransformInfoObjectConfig), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "get()"]))], []),
            local(l_replace, new('JcReplace', [l_templateKey, l_templateValue])),
            set(l_rootView, send(l_replace, jm_all, [l_rootView]))]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_CompoundContextTransformInfoObjectConfig), jm_putF, [cat(str("End: Result of a compound view: "), str(l_rootView)), this, "get()"]))], []),
        ret(l_rootView)]).

    
jmethod('JcCompoundContextTransformInfoObjectConfig', i, jm_createInputStream, [],
    [nop,
        local(l_completeTemplateViewBytes, send(send(this, jm_get, []), jm_getBytes, [])),
        local(l_bais, new('JcByteArrayInputStream', [l_completeTemplateViewBytes])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_CompoundContextTransformInfoObjectConfig), jm_putF, [cat(str("Template: "), str(send(rt(newString, [l_completeTemplateViewBytes]), jm_toString, []))), this, "createInputStream()"]))], []),
        ret(l_bais)]).

