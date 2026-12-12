% Generated Code Do Not Modify

jclass('JcCssPropertyValidationFactory', 'JObject', [], [], [], 'org.allbinary.logic.visual.dhtml.style.css.property', class).

jmethod('JcCssPropertyValidationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCssPropertyValidationFactory', s, jnew, [],
    [ret(alloc('JcCssPropertyValidationFactory', jinit_JcCssPropertyValidationFactory, [], false))]).

jmethod('JcCssPropertyValidationFactory', i, jinit_JcCssPropertyValidationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCssPropertyValidationFactory', s, jm_getInstance, [l_node],
    [nop,
        ret(new('JcFontFamilyValidation', [l_node]))]).

