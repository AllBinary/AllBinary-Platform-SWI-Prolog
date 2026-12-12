% Generated Code Do Not Modify

jclass('JcGenericValidator', 'JcValidatorBase', [], [], [], 'org.allbinary.logic.control.validate', class).

jmethod('JcGenericValidator', s, jclinit, [],
    [nop,
        do(scall('JcValidatorBase', jclinit, []))]).

    
jmethod('JcGenericValidator', s, jnew, [],
    [ret(alloc('JcGenericValidator', jinit_JcGenericValidator, [], false))]).

jmethod('JcGenericValidator', i, jinit_JcGenericValidator, [],
    [nop,
        do(nv(this, 'JcValidatorBase', jinit_JcValidatorBase, []))]).

    
jmethod('JcGenericValidator', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcGenericValidator', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

