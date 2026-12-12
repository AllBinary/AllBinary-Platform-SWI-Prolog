% Generated Code Do Not Modify

jclass('JcStylesValidationFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.style', class).

jmethod('JcStylesValidationFactory', s, jclinit, [],
    [nop,
        set(sf('JcStylesValidationFactory', 'instance'), new('JcStylesValidationFactory', []))]).

    
jmethod('JcStylesValidationFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStylesValidationFactory', 'instance'))]).

    
jmethod('JcStylesValidationFactory', s, jnew, [],
    [ret(alloc('JcStylesValidationFactory', jinit_JcStylesValidationFactory, [], false))]).

jmethod('JcStylesValidationFactory', i, jinit_JcStylesValidationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStylesValidationFactory', i, jm_getInstance, [l_document],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_nodeList, send(l_document, jm_getElementsByTagName, [fld(scall('JcStylesData', jm_getInstance, []), f_NAME)])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Style Present: "), str(scall('JcXmlDocumentHelper', jm_toString, [l_document]))), this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Styles Present: "), str(send(l_nodeList, jm_getLength, []))), this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_stylesNode, send(l_nodeList, jm_item, [l_index])),
            local(l_styleNodeList, scall('JcDomSearchHelper', jm_getAllNodes, [fld(scall('JcStyleData', jm_getInstance, []), f_NAME), send(l_stylesNode, jm_getChildNodes, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Style Nodes Present: "), str(send(l_styleNodeList, jm_size, []))), this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
            for([local(l_styleNodesIndex, 0)], cmp(lt, l_styleNodesIndex, send(l_styleNodeList, jm_size, [])), [do(pre(l_styleNodesIndex, i, 1))], [
                local(l_styleNode, send(l_styleNodeList, jm_get, [l_styleNodesIndex])),
                local(l_cssElementStyleNodeList, scall('JcDomSearchHelper', jm_getAllNodes, [fld(scall('JcCssElementData', jm_getInstance, []), f_NAME), send(l_styleNode, jm_getChildNodes, [])])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Element Nodes Present: "), str(send(l_cssElementStyleNodeList, jm_size, []))), this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
                ret(scall('JcCssElementsValidationFactory', jm_getInstance, [l_cssElementStyleNodeList]))])]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["No Style Present", this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
        ret(new('JcBasicArrayListD', []))]).

    
jmethod('JcStylesValidationFactory', s, jm_getInstance, [l_hashMap],
    [nop,
        local(l_stylesDocument, send(l_hashMap, jm_get, [sf('JcNameSpaceRequestParamData', 'DOCUMENT')])),
        ret(send(scall('JcStylesValidationFactory', jm_getInstance, []), jm_getInstance, [l_stylesDocument]))]).

