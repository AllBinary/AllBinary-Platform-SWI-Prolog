% Generated Code Do Not Modify

jclass('JcValidation', 'JObject', ['JcValidationInterface'], [f_commonStrings = null], [], 'org.allbinary.logic.control.validate', class).

jmethod('JcValidation', s, jclinit, [],
    [nop]).

jmethod('JcValidation', s, jnew, [],
    [ret(alloc('JcValidation', jinit_JcValidation, [], false))]).

jmethod('JcValidation', i, jinit_JcValidation, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcValidation', i, jm_isValid, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcValidation', i, jm_validationInfo, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

