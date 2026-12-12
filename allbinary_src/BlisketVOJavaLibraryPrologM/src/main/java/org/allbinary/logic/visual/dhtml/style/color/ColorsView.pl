% Generated Code Do Not Modify

jclass('JcColorsView', 'JObject', ['JcDomNodeInterface'], [f_commonPhoneStrings = null, f_HEXRADIX = 0, f_MAX = 0, f_delta = 0], [], 'org.allbinary.logic.visual.dhtml.style.color', class).

jmethod('JcColorsView', s, jclinit, [],
    [nop]).

    
jmethod('JcColorsView', s, jnew, [],
    [ret(alloc('JcColorsView', jinit_JcColorsView, [], false))]).

jmethod('JcColorsView', i, jinit_JcColorsView, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonPhoneStrings), scall('JcCommonPhoneStrings', jm_getInstance, [])),
        set(fld(this, f_HEXRADIX), 16),
        set(fld(this, f_MAX), 255),
        set(fld(this, f_delta), 20)]).

    
jmethod('JcColorsView', i, jm_getColorNode, [l_document, l_redIndex, l_greenIndex, l_blueIndex],
    [nop,
        local(l_hexColorStringBuffer, new('JcStringMaker', [])),
        if(cmp(lt, l_redIndex, fld(this, f_HEXRADIX)), [
            do(send(l_hexColorStringBuffer, jm_append, [fld(fld(this, f_commonPhoneStrings), f_ZERO)]))], []),
        do(send(l_hexColorStringBuffer, jm_append, [scall('JcInteger', jm_toString, [l_redIndex, fld(this, f_HEXRADIX)])])),
        if(cmp(lt, l_greenIndex, fld(this, f_HEXRADIX)), [
            do(send(l_hexColorStringBuffer, jm_append, [fld(fld(this, f_commonPhoneStrings), f_ZERO)]))], []),
        do(send(l_hexColorStringBuffer, jm_append, [scall('JcInteger', jm_toString, [l_greenIndex, fld(this, f_HEXRADIX)])])),
        if(cmp(lt, l_blueIndex, fld(this, f_HEXRADIX)), [
            do(send(l_hexColorStringBuffer, jm_append, [fld(fld(this, f_commonPhoneStrings), f_ZERO)]))], []),
        do(send(l_hexColorStringBuffer, jm_append, [scall('JcInteger', jm_toString, [l_blueIndex, fld(this, f_HEXRADIX)])])),
        local(l_colorNode, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcColorData', jm_getInstance, []), f_NAME), send(l_hexColorStringBuffer, jm_toString, [])])),
        ret(l_colorNode)]).

    
jmethod('JcColorsView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcColorsData', jm_getInstance, []), f_NAME), "RGB Colors In Hex"])),
        local(l_blackNode, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcColorData', jm_getInstance, []), f_NAME), "000000"])),
        do(send(l_node, jm_appendChild, [l_blackNode])),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_MAX)), [set(l_index, bin(i, add, l_index, fld(this, f_delta)))], [
            local(l_hexColorStringBuffer, new('JcStringMaker', [])),
            if(cmp(lt, l_index, fld(this, f_HEXRADIX)), [
                do(send(l_hexColorStringBuffer, jm_append, [fld(fld(this, f_commonPhoneStrings), f_ZERO)]))], []),
            do(send(l_hexColorStringBuffer, jm_append, [scall('JcInteger', jm_toString, [l_index, fld(this, f_HEXRADIX)])])),
            if(cmp(lt, l_index, fld(this, f_HEXRADIX)), [
                do(send(l_hexColorStringBuffer, jm_append, [fld(fld(this, f_commonPhoneStrings), f_ZERO)]))], []),
            do(send(l_hexColorStringBuffer, jm_append, [scall('JcInteger', jm_toString, [l_index, fld(this, f_HEXRADIX)])])),
            if(cmp(lt, l_index, fld(this, f_HEXRADIX)), [
                do(send(l_hexColorStringBuffer, jm_append, [fld(fld(this, f_commonPhoneStrings), f_ZERO)]))], []),
            do(send(l_hexColorStringBuffer, jm_append, [scall('JcInteger', jm_toString, [l_index, fld(this, f_HEXRADIX)])])),
            local(l_colorNode, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcColorData', jm_getInstance, []), f_NAME), send(l_hexColorStringBuffer, jm_toString, [])])),
            do(send(l_node, jm_appendChild, [l_colorNode]))]),
        local(l_whiteNode, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcColorData', jm_getInstance, []), f_NAME), "FFFFFF"])),
        do(send(l_node, jm_appendChild, [l_whiteNode])),
        for([local(l_blueIndex, bin(i, div, fld(this, f_MAX), 2))], cmp(lt, l_blueIndex, fld(this, f_MAX)), [set(l_blueIndex, bin(i, add, l_blueIndex, fld(this, f_delta)))], [
            for([local(l_greenIndex, 0)], cmp(lt, l_greenIndex, bin(i, div, fld(this, f_MAX), 2)), [set(l_greenIndex, bin(i, add, l_greenIndex, fld(this, f_delta)))], [
                for([local(l_redIndex, 0)], cmp(lt, l_redIndex, bin(i, div, fld(this, f_MAX), 2)), [set(l_redIndex, bin(i, add, l_redIndex, fld(this, f_delta)))], [
                    do(send(l_node, jm_appendChild, [send(this, jm_getColorNode, [l_document, l_redIndex, l_greenIndex, l_blueIndex])]))])])]),
        for([local(l_redIndex, bin(i, div, fld(this, f_MAX), 2))], cmp(lt, l_redIndex, fld(this, f_MAX)), [set(l_redIndex, bin(i, add, l_redIndex, fld(this, f_delta)))], [
            for([local(l_greenIndex, 0)], cmp(lt, l_greenIndex, bin(i, div, fld(this, f_MAX), 2)), [set(l_greenIndex, bin(i, add, l_greenIndex, fld(this, f_delta)))], [
                for([local(l_blueIndex, 0)], cmp(lt, l_blueIndex, bin(i, div, fld(this, f_MAX), 2)), [set(l_blueIndex, bin(i, add, l_blueIndex, fld(this, f_delta)))], [
                    do(send(l_node, jm_appendChild, [send(this, jm_getColorNode, [l_document, l_redIndex, l_greenIndex, l_blueIndex])]))])])]),
        for([local(l_greenIndex, bin(i, div, fld(this, f_MAX), 2))], cmp(lt, l_greenIndex, fld(this, f_MAX)), [set(l_greenIndex, bin(i, add, l_greenIndex, fld(this, f_delta)))], [
            for([local(l_redIndex, 0)], cmp(lt, l_redIndex, bin(i, div, fld(this, f_MAX), 2)), [set(l_redIndex, bin(i, add, l_redIndex, fld(this, f_delta)))], [
                for([local(l_blueIndex, 0)], cmp(lt, l_blueIndex, bin(i, div, fld(this, f_MAX), 2)), [set(l_blueIndex, bin(i, add, l_blueIndex, fld(this, f_delta)))], [
                    do(send(l_node, jm_appendChild, [send(this, jm_getColorNode, [l_document, l_redIndex, l_greenIndex, l_blueIndex])]))])])]),
        for([local(l_greenIndex, 0)], cmp(lt, l_greenIndex, fld(this, f_MAX)), [set(l_greenIndex, bin(i, add, l_greenIndex, bin(i, mul, 2, fld(this, f_delta))))], [
            for([local(l_redIndex, 0)], cmp(lt, l_redIndex, fld(this, f_MAX)), [set(l_redIndex, bin(i, add, l_redIndex, bin(i, mul, 2, fld(this, f_delta))))], [
                for([local(l_blueIndex, 0)], cmp(lt, l_blueIndex, fld(this, f_MAX)), [set(l_blueIndex, bin(i, add, l_blueIndex, bin(i, mul, 2, fld(this, f_delta))))], [
                    do(send(l_node, jm_appendChild, [send(this, jm_getColorNode, [l_document, l_redIndex, l_greenIndex, l_blueIndex])]))])])]),
        ret(l_node)]).

