% Generated Code Do Not Modify

jclass('JcShippingMethodsFactory', 'JObject', [], [f_defaultShippingMethodInterface = null, f_document = null, f_shippingVector = null], ['SHIPPINGMETHODSFILEPATHSTRING' = null, 'SHIPPINGMETHODSFILENAME' = null], 'org.allbinary.business.user.commerce.shipping', class).

jmethod('JcShippingMethodsFactory', s, jclinit, [],
    [nop,
        do(scall('JcShippingMethodsFactory', jclinitBlock1, [])),
        set(sf('JcShippingMethodsFactory', 'SHIPPINGMETHODSFILENAME'), "shippingMethods.xml")]).

    
jmethod('JcShippingMethodsFactory', s, jclinitBlock1, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_sep, fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)),
        do(send(l_stringBuffer, jm_append, [l_sep])),
        do(send(l_stringBuffer, jm_append, ["generic"])),
        do(send(l_stringBuffer, jm_append, [l_sep])),
        do(send(l_stringBuffer, jm_append, ["shipping"])),
        do(send(l_stringBuffer, jm_append, [l_sep])),
        set(sf('JcShippingMethodsFactory', 'SHIPPINGMETHODSFILEPATHSTRING'), send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcShippingMethodsFactory', s, jnew, [l_abeClientInformation, l_storeFrontInterface],
    [ret(alloc('JcShippingMethodsFactory', jinit_JcShippingMethodsFactory, [l_abeClientInformation, l_storeFrontInterface], false))]).

jmethod('JcShippingMethodsFactory', i, jinit_JcShippingMethodsFactory, [l_abeClientInformation, l_storeFrontInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_sep, fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
        do(send(l_stringBuffer, jm_append, [send(l_storeFrontInterface, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [l_sep])),
        do(send(l_stringBuffer, jm_append, [sf('JcShippingMethodsFactory', 'SHIPPINGMETHODSFILEPATHSTRING')])),
        local(l_abPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), sf('JcShippingMethodsFactory', 'SHIPPINGMETHODSFILENAME')])),
        local(l_data, send(new('JcCryptFileReader', [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_get, [l_abPath])),
        set(fld(this, f_document), scall('JcDomDocumentHelper', jm_create, [l_data])),
        set(fld(this, f_shippingVector), new('JcBasicArrayListD', [])),
        local(l_nodeList, send(fld(this, f_document), jm_getElementsByTagName, [sf('JcShippingMethodsData', 'NAME')])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_nodeList, jm_item, [l_index])),
            local(l_shippingMethodNodeChildren, send(l_node, jm_getChildNodes, [])),
            local(l_shippingMethodNameNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcShippingMethodData', 'NAME'), l_shippingMethodNodeChildren])),
            local(l_classNameNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDynamicObjectData', 'NAME'), send(l_shippingMethodNameNode, jm_getChildNodes, [])])),
            local(l_shippingMethodClassName, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_classNameNode])),
            local(l_shippingMethodInterface, send(scall('JcAbeFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_shippingMethodClassName])),
            do(send(fld(this, f_shippingVector), jm_add, [l_shippingMethodInterface])),
            local(l_defaultShippingMethodNameNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcShippingMethodData', 'DEFAULT'), send(l_shippingMethodNameNode, jm_getChildNodes, [])])),
            local(l_defaultShippingMethodNameNodeValue, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_defaultShippingMethodNameNode])),
            if(and(ne(l_defaultShippingMethodNameNodeValue, null), eq(send(l_defaultShippingMethodNameNodeValue, jm_compareTo, [sf('JcShippingMethodData', 'DEFAULT')]), 0)), [
                set(fld(this, f_defaultShippingMethodInterface), l_shippingMethodInterface)], [])]),
        if(cmp(lt, send(fld(this, f_shippingVector), jm_size, []), 1), [
            set(fld(this, f_defaultShippingMethodInterface), new('JcBasicWeightShippingModuleView', [])),
            do(send(fld(this, f_shippingVector), jm_add, [fld(this, f_defaultShippingMethodInterface)])),
            do(send(fld(this, f_shippingVector), jm_add, [new('JcNoShippingModuleView', [])]))], [])]).

    
jmethod('JcShippingMethodsFactory', i, jm_getInstance, [],
    [nop,
        ret(fld(this, f_shippingVector))]).

    
jmethod('JcShippingMethodsFactory', i, jm_getDefaultInstance, [],
    [nop,
        ret(fld(this, f_defaultShippingMethodInterface))]).

