% Generated Code Do Not Modify

jclass('JcCssElementValidationFactory', 'JObject', [], [], [], 'org.allbinary.logic.visual.dhtml.style.css', class).

jmethod('JcCssElementValidationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCssElementValidationFactory', s, jnew, [],
    [ret(alloc('JcCssElementValidationFactory', jinit_JcCssElementValidationFactory, [], false))]).

jmethod('JcCssElementValidationFactory', i, jinit_JcCssElementValidationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCssElementValidationFactory', s, jm_getInstance, [l_node],
    [nop,
        ret(new('JcCssElementValidation', [l_node]))]).

