% Generated Code Do Not Modify

jclass('JcCssElementsValidationFactory', 'JObject', [], [], [], 'org.allbinary.logic.visual.dhtml.style.css', class).

jmethod('JcCssElementsValidationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCssElementsValidationFactory', s, jnew, [],
    [ret(alloc('JcCssElementsValidationFactory', jinit_JcCssElementsValidationFactory, [], false))]).

jmethod('JcCssElementsValidationFactory', i, jinit_JcCssElementsValidationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCssElementsValidationFactory', s, jm_getInstance, [l_cssElementStyleNodeList],
    [ret(overload(static('JcCssElementsValidationFactory'), [jm_getInstance__1, jm_getInstance__2], [['L:JcBasicArrayList'], ['L:JcHashMap']], [l_cssElementStyleNodeList]))]).

jmethod('JcCssElementsValidationFactory', s, jm_getInstance__1, [l_cssElementStyleNodeList],
    [nop,
        local(l_styles, new('JcBasicArrayListD', [])),
        local(l_size, send(l_cssElementStyleNodeList, jm_size, [])),
        local(l_cssElementStyleNode, null),
        local(l_cssValidationInterface, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_cssElementStyleNode, send(l_cssElementStyleNodeList, jm_get, [l_index])),
            set(l_cssValidationInterface, scall('JcCssElementValidationFactory', jm_getInstance, [l_cssElementStyleNode])),
            do(send(l_styles, jm_add, [l_cssValidationInterface]))]),
        ret(l_styles)]).

    
jmethod('JcCssElementsValidationFactory', s, jm_getInstance__2, [l_hashMap],
    [nop,
        local(l_styles, new('JcBasicArrayListD', [])),
        ret(l_styles)]).

