% Generated Code Do Not Modify

jclass('JcSimpleStateTaxModule', 'JObject', ['JcTaxModuleInterface'], [f_logUtil = null, f_commonStrings = null, f_streetAddress = null, f_storeFrontInterface = null, f_ALL = null, f_STATETAXPATH = null, f_STATETAXFILE = null, f_document = null], [], 'org.allbinary.business.user.commerce.money.tax.modules', class).

jmethod('JcSimpleStateTaxModule', s, jclinit, [],
    [nop]).

    
jmethod('JcSimpleStateTaxModule', s, jnew, [],
    [ret(alloc('JcSimpleStateTaxModule', jinit_JcSimpleStateTaxModule, [], false))]).

jmethod('JcSimpleStateTaxModule', i, jinit_JcSimpleStateTaxModule, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_ALL), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_STAR)),
        set(fld(this, f_STATETAXPATH), "/generic/taxes/"),
        set(fld(this, f_STATETAXFILE), "stateTaxation.xml")]).

    
jmethod('JcSimpleStateTaxModule', i, jm_getTaxRate, [l_streetAddress, l_storeFrontInterface],
    [nop,
        set(fld(this, f_streetAddress), l_streetAddress),
        set(fld(this, f_storeFrontInterface), l_storeFrontInterface),
        local(l_fileAbPath, new('JcAbPath', [cat(str(cat(str(cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)))), str(send(fld(this, f_storeFrontInterface), jm_getName, [])))), str(fld(this, f_STATETAXPATH))), fld(this, f_STATETAXFILE)])),
        local(l_data, send(new('JcCryptFileReader', [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_get, [l_fileAbPath])),
        set(fld(this, f_document), scall('JcDomDocumentHelper', jm_create, [l_data])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAX)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Tax Doc: "), str(scall('JcXmlDocumentHelper', jm_toString, [fld(this, f_document)]))), this, "getTaxRate"]))], []),
        local(l_state, send(fld(this, f_streetAddress), jm_getState, [])),
        local(l_country, send(fld(this, f_streetAddress), jm_getCountry, [])),
        set(l_state, send(l_state, jm_toUpperCase, [])),
        local(l_nodeList, send(fld(this, f_document), jm_getElementsByTagName, [sf('JcTaxData', 'NAME')])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_nodeList, jm_item, [l_index])),
            local(l_taxNodeChildren, send(l_node, jm_getChildNodes, [])),
            local(l_streetAddressNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcStreetAddressData', 'NAME'), l_taxNodeChildren])),
            local(l_taxableStreetAddress, new('JcStreetAddress', [l_streetAddressNode])),
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            if(and(and(not(send(l_stringValidationUtil, jm_isEmpty, [l_country])), not(send(l_stringValidationUtil, jm_isEmpty, [send(l_taxableStreetAddress, jm_getCountry, [])]))), eq(send(l_country, jm_compareTo, [send(l_taxableStreetAddress, jm_getCountry, [])]), 0)), [
                if(and(and(ne(l_state, null), ne(send(l_taxableStreetAddress, jm_getState, []), null)), eq(send(l_state, jm_compareTo, [send(l_taxableStreetAddress, jm_getState, [])]), 0)), [
                    local(l_rateNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcTaxData', 'RATE'), l_taxNodeChildren])),
                    local(l_taxRate, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_rateNode])),
                    local(l_taxRateFloat, bin(d, mul, conv(d, send(l_taxRate, jm_floatValue, [])), 0.01)),
                    ret(l_taxRateFloat)], [])], [])]),
        ret(0)]).

    
jmethod('JcSimpleStateTaxModule', i, jm_isValid, [l_streetAddress, l_storeFrontInterface],
    [nop,
        try([
            set(fld(this, f_streetAddress), l_streetAddress),
            set(fld(this, f_storeFrontInterface), l_storeFrontInterface),
            local(l_fileAbPath, new('JcAbPath', [cat(str(cat(str(cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)))), str(send(fld(this, f_storeFrontInterface), jm_getName, [])))), str(fld(this, f_STATETAXPATH))), fld(this, f_STATETAXFILE)])),
            local(l_data, send(new('JcCryptFileReader', [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)]), jm_get, [l_fileAbPath])),
            set(fld(this, f_document), scall('JcDomDocumentHelper', jm_create, [l_data])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAX)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Tax Doc: "), str(scall('JcXmlDocumentHelper', jm_toString, [fld(this, f_document)]))), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            local(l_country, send(fld(this, f_streetAddress), jm_getCountry, [])),
            local(l_rootNode, send(send(fld(this, f_document), jm_getElementsByTagName, [fld(scall('JcTransformInfoObjectConfigData', jm_getInstance, []), f_NAME)]), jm_item, [0])),
            local(l_nodeList, send(fld(this, f_document), jm_getElementsByTagName, [sf('JcTaxData', 'NAME')])),
            for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                local(l_node, send(l_nodeList, jm_item, [l_index])),
                local(l_taxNodeChildren, send(l_node, jm_getChildNodes, [])),
                local(l_streetAddressNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcStreetAddressData', 'NAME'), l_taxNodeChildren])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAX)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["StreetAddress Node: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_streetAddressNode, jm_getNodeName, [])])),
                    do(send(l_stringBuffer, jm_append, [" Value: "])),
                    do(send(l_stringBuffer, jm_append, [send(l_streetAddressNode, jm_getNodeValue, [])])),
                    do(send(l_stringBuffer, jm_append, [" Number Of Children: "])),
                    do(send(l_stringBuffer, jm_appendint, [conv(i, send(send(l_streetAddressNode, jm_getChildNodes, []), jm_getLength, []))])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                local(l_taxableStreetAddress, new('JcStreetAddress', [l_streetAddressNode])),
                local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
                if(and(and(not(send(l_stringValidationUtil, jm_isEmpty, [l_country])), not(send(l_stringValidationUtil, jm_isEmpty, [send(l_taxableStreetAddress, jm_getCountry, [])]))), eq(send(send(l_taxableStreetAddress, jm_getCountry, []), jm_compareTo, [fld(this, f_ALL)]), 0)), [
                    ret(true)], []),
                if(and(and(not(send(l_stringValidationUtil, jm_isEmpty, [l_country])), not(send(l_stringValidationUtil, jm_isEmpty, [send(l_taxableStreetAddress, jm_getCountry, [])]))), eq(send(l_country, jm_compareTo, [send(l_taxableStreetAddress, jm_getCountry, [])]), 0)), [
                    local(l_state, send(fld(this, f_streetAddress), jm_getState, [])),
                    if(ne(l_state, null), [
                        ret(true)], [])], [])]),
            ret(false)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

