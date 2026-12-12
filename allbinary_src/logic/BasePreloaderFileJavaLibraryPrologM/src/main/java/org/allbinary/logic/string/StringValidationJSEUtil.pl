% Generated Code Do Not Modify

jclass('JcStringValidationJSEUtil', 'JObject', [], [], [], 'org.allbinary.logic.string', class).

jmethod('JcStringValidationJSEUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcStringValidationJSEUtil', s, jnew, [],
    [ret(alloc('JcStringValidationJSEUtil', jinit_JcStringValidationJSEUtil, [], false))]).

jmethod('JcStringValidationJSEUtil', i, jinit_JcStringValidationJSEUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStringValidationJSEUtil', s, jm_isBlank, [l_string],
    [nop,
        local(l_len, send(l_string, jm_length, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_len), [do(pre(l_i, i, 1))], [
            local(l_c, send(l_string, jm_charAt, [l_i])),
            if(eq(scall('JcCharacter', jm_isWhitespace, [l_c]), false), [
                ret(false)], [])]),
        ret(true)]).

