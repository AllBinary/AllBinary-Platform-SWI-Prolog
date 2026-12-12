% Generated Code Do Not Modify

jclass('JcCssPropertiesValidationFactory', 'JObject', [], [], [], 'org.allbinary.logic.visual.dhtml.style.css.property', class).

jmethod('JcCssPropertiesValidationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCssPropertiesValidationFactory', s, jnew, [],
    [ret(alloc('JcCssPropertiesValidationFactory', jinit_JcCssPropertiesValidationFactory, [], false))]).

jmethod('JcCssPropertiesValidationFactory', i, jinit_JcCssPropertiesValidationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCssPropertiesValidationFactory', s, jm_getInstance, [l_nodeList],
    [ret(overload(static('JcCssPropertiesValidationFactory'), [jm_getInstance__1, jm_getInstance__2], [['L:JcNodeList'], ['L:JcHashMap']], [l_nodeList]))]).

jmethod('JcCssPropertiesValidationFactory', s, jm_getInstance__1, [l_nodeList],
    [nop,
        local(l_propertiesVector, new('JcBasicArrayListD', [])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_node, send(l_nodeList, jm_item, [l_index])),
            if(eq(send(send(l_node, jm_getNodeName, []), jm_compareTo, [fld(scall('JcCssPropertyData', jm_getInstance, []), f_NAME)]), 0), [
                local(l_cssPropertyValidationInterface, scall('JcCssPropertyValidationFactory', jm_getInstance, [l_node])),
                do(send(l_propertiesVector, jm_add, [l_cssPropertyValidationInterface]))], [])]),
        ret(l_propertiesVector)]).

    
jmethod('JcCssPropertiesValidationFactory', s, jm_getInstance__2, [l_hashMap],
    [nop,
        local(l_styles, new('JcBasicArrayListD', [])),
        ret(l_styles)]).

