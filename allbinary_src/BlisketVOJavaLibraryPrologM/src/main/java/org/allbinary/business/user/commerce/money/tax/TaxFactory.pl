% Generated Code Do Not Modify

jclass('JcTaxFactory', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_TAXATIONFILENAME = null], ['instance' = null], 'org.allbinary.business.user.commerce.money.tax', class).

jmethod('JcTaxFactory', s, jclinit, [],
    [nop,
        set(sf('JcTaxFactory', 'instance'), new('JcTaxFactory', []))]).

    
jmethod('JcTaxFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTaxFactory', 'instance'))]).

    
jmethod('JcTaxFactory', s, jnew, [],
    [ret(alloc('JcTaxFactory', jinit_JcTaxFactory, [], false))]).

jmethod('JcTaxFactory', i, jinit_JcTaxFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_TAXATIONFILENAME), "taxationMethod.xml")]).

    
jmethod('JcTaxFactory', i, jm_getInstance, [l_abeClientInformation, l_storeFrontInterface],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
        do(send(l_stringBuffer, jm_append, [send(l_storeFrontInterface, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        do(send(l_stringBuffer, jm_append, ["generic"])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        do(send(l_stringBuffer, jm_append, ["taxes"])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        local(l_abPath, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(this, f_TAXATIONFILENAME)])),
        local(l_transformInfoObjectConfigData, scall('JcTransformInfoObjectConfigData', jm_getInstance, [])),
        local(l_data, send(new('JcCryptFileReader', [fld(l_transformInfoObjectConfigData, f_UNCRYPTED_EXTENSION), fld(l_transformInfoObjectConfigData, f_ENCRYPTED_EXTENSION)]), jm_get, [l_abPath])),
        local(l_document, scall('JcDomDocumentHelper', jm_create, [l_data])),
        local(l_taxNameNodeList, send(l_document, jm_getElementsByTagName, [sf('JcTaxData', 'NAME')])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_taxNameNodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_taxNameNodeList, jm_item, [l_index])),
            local(l_nodeList, send(l_node, jm_getChildNodes, [])),
            if(ne(l_nodeList, null), [
                local(l_classNameNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDynamicObjectData', 'NAME'), l_nodeList])),
                if(ne(l_classNameNode, null), [
                    local(l_className, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_classNameNode])),
                    ret(send(scall('JcAbeFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_className]))], [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAX)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Class Node Null", this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], [])])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAX)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Tax Name Node Node Children", this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], [])])]),
        ret(new('JcSimpleStateTaxModule', []))]).

