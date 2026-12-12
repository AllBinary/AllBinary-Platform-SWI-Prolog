% Generated Code Do Not Modify

jclass('JcNameSpaceRequestParam', 'JObject', [], [f_logUtil = null, f_nameSpaceVector = null, f_nameSpacePropertiesHashMap = null, f_value = null], [], 'org.allbinary.logic.communication.http.request', class).

jmethod('JcNameSpaceRequestParam', s, jclinit, [],
    [nop]).

    
jmethod('JcNameSpaceRequestParam', s, jnew, [l_nameSpace, l_value],
    [ret(alloc('JcNameSpaceRequestParam', jinit_JcNameSpaceRequestParam, [l_nameSpace, l_value], false))]).

jmethod('JcNameSpaceRequestParam', i, jinit_JcNameSpaceRequestParam, [l_nameSpace, l_value],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_nameSpaceVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_nameSpacePropertiesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        set(fld(this, f_value), l_value),
        local(l_beginIndex, send(l_nameSpace, jm_indexOf, [sf('JcNameSpaceRequestParamData', 'NAME')])),
        if(cmp(lt, l_beginIndex, 0), [
            throw(new('JcException', ["Not a NameSpaceRequest"]))], []),
        local(l_packages, send(l_nameSpace, jm_substring, [bin(i, add, bin(i, add, l_beginIndex, send(sf('JcNameSpaceRequestParamData', 'NAME'), jm_length, [])), send(sf('JcNameSpaceRequestParamData', 'SEP'), jm_length, []))])),
        local(l_sepTokenizer, new('JcTokenizer', [sf('JcNameSpaceRequestParamData', 'SEP')])),
        local(l_nameSpaceWithPropertiesVector, send(l_sepTokenizer, jm_getTokensFromString, [l_packages, new('JcBasicArrayListD', [])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(jesc("\\nSep Tokens: ")), str(send(l_nameSpaceWithPropertiesVector, jm_toString, []))), this, "NameSpaceRequestParam()"]))], []),
        local(l_nameSpaceAndPropertiesTokenizer, new('JcTokenizer', [sf('JcNameSpaceRequestParamData', 'PROPERTIES')])),
        local(l_packageIndex, 0),
        local(l_list, new('JcBasicArrayListD', [])),
        local(l_index, 0),
        local(l_size, send(l_nameSpaceWithPropertiesVector, jm_size, [])),
        while(cmp(lt, l_index, l_size), [
            local(l_nameSpaceWithProperties, send(l_nameSpaceWithPropertiesVector, jm_get, [post(l_index, i, 1)])),
            do(send(l_list, jm_clear, [])),
            local(l_nameSpaceAndPropertiesVector, send(l_nameSpaceAndPropertiesTokenizer, jm_getTokensFromString, [l_nameSpaceWithProperties, l_list])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(jesc("\\nPackageName and PackageName Properties Tokens: ")), str(send(l_nameSpaceAndPropertiesVector, jm_toString, []))), this, "NameSpaceRequestParam()"]))], []),
            if(cmp(gt, send(l_nameSpaceAndPropertiesVector, jm_size, []), 0), [
                local(l_packageName, send(l_nameSpaceAndPropertiesVector, jm_get, [0])),
                if(eq(l_packageName, null), [
                    throw(new('JcException', ["Package Name Is Null"]))], []),
                do(send(fld(this, f_nameSpaceVector), jm_add, [l_packageName])),
                if(cmp(gt, send(l_nameSpaceAndPropertiesVector, jm_size, []), 1), [
                    local(l_properties, send(l_nameSpaceAndPropertiesVector, jm_get, [1])),
                    local(l_packagePropertiesHashMap, send(this, jm_generatePackagePropertiesHashMap, [l_properties])),
                    do(send(fld(this, f_nameSpacePropertiesHashMap), jm_put, [str(l_packageIndex), l_packagePropertiesHashMap]))], []),
                do(pre(l_packageIndex, i, 1))], [])]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("NameSpace: "), str(send(fld(this, f_nameSpaceVector), jm_toString, []))), this, "NameSpaceRequestParam()"]))], [])]).

    
jmethod('JcNameSpaceRequestParam', i, jm_getPackages, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("NameSpace: "), str(send(fld(this, f_nameSpaceVector), jm_toString, []))), this, "getPackages()"]))], []),
        ret(fld(this, f_nameSpaceVector))]).

    
jmethod('JcNameSpaceRequestParam', i, jm_getPackageProperties, [l_packageIndex],
    [nop,
        local(l_packagePropertiesHashMap, send(fld(this, f_nameSpacePropertiesHashMap), jm_get, [str(l_packageIndex)])),
        if(eq(l_packagePropertiesHashMap, null), [
            set(l_packagePropertiesHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, []))], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Package Properties: "), str(send(l_packagePropertiesHashMap, jm_toString, []))), this, "getPackagesProperties()"]))], []),
        ret(l_packagePropertiesHashMap)]).

    
jmethod('JcNameSpaceRequestParam', i, jm_getValue, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(jesc("\\nValue: ")), str(fld(this, f_value))), this, "getValue()"]))], []),
        ret(fld(this, f_value))]).

    
jmethod('JcNameSpaceRequestParam', i, jm_generatePackagePropertiesHashMap, [l_properties],
    [nop,
        local(l_propertiesTokenizer, new('JcTokenizer', [sf('JcNameSpaceRequestParamData', 'PROPERTIESSEPARATOR')])),
        local(l_packagePropertiesHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_propertyVector, send(l_propertiesTokenizer, jm_getTokensFromString, [l_properties, new('JcBasicArrayListD', [])])),
        local(l_list, new('JcBasicArrayListD', [])),
        local(l_propertyTokenizer, new('JcTokenizer', [fld(scall('JcHtmlNameMathData', jm_getInstance, []), f_EQUALS)])),
        local(l_index, 0),
        local(l_size, send(l_propertyVector, jm_size, [])),
        while(cmp(lt, l_index, l_size), [
            local(l_property, send(l_propertyVector, jm_get, [l_index])),
            do(send(l_list, jm_clear, [])),
            local(l_propertyNameValueVector, send(l_propertyTokenizer, jm_getTokensFromString, [l_property, l_list])),
            local(l_index2, 0),
            while(cmp(lt, l_index2, send(l_propertyNameValueVector, jm_size, [])), [
                local(l_propertyName, send(l_propertyNameValueVector, jm_get, [post(l_index2, i, 1)])),
                if(cmp(gt, send(l_propertyNameValueVector, jm_size, []), 1), [
                    local(l_propertyValue, send(l_propertyNameValueVector, jm_get, [post(l_index2, i, 1)])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPREQUEST)]), [
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str(jesc("\\nProperty Name: ")), str(l_propertyName))), str(jesc("\\nProperty Value: ")))), str(l_propertyValue)), this, "generatePackagePropertiesHashMap()"]))], []),
                    do(send(l_packagePropertiesHashMap, jm_put, [l_propertyName, l_propertyValue]))], [
                    do(send(l_packagePropertiesHashMap, jm_put, [l_propertyName, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))])])]),
        ret(l_packagePropertiesHashMap)]).

