% Generated Code Do Not Modify

jclass('JcValidatorBase', 'JObject', ['JcValidatorBaseInterface'], [], ['instance' = null], 'org.allbinary.logic.control.validate', class).

jmethod('JcValidatorBase', s, jclinit, [],
    [nop,
        set(sf('JcValidatorBase', 'instance'), new('JcValidatorBase', []))]).

    
jmethod('JcValidatorBase', s, jm_getInstance, [],
    [nop,
        ret(sf('JcValidatorBase', 'instance'))]).

    
jmethod('JcValidatorBase', s, jnew, [],
    [ret(alloc('JcValidatorBase', jinit_JcValidatorBase, [], false))]).

jmethod('JcValidatorBase', i, jinit_JcValidatorBase, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcValidatorBase', i, jm_isValid, [],
    [nop,
        ret(fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE))]).

    
jmethod('JcValidatorBase', i, jm_validationInfo, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcValidatorBase', i, jm_toHashtable, [],
    [nop,
        ret(fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

    
jmethod('JcValidatorBase', i, jm_toList, [],
    [nop,
        ret(send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))]).

