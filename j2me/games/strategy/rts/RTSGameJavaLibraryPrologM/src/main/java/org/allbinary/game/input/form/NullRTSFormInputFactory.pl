% Generated Code Do Not Modify

jclass('JcNullRTSFormInputFactory', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.game.input.form', class).

jmethod('JcNullRTSFormInputFactory', s, jclinit, [],
    [nop,
        set(sf('JcNullRTSFormInputFactory', 'SINGLETON'), new('JcRTSFormInput', [fld(scall('JcBasicGroupFactory', jm_getInstance, []), f_NONE_ARRAY)]))]).

jmethod('JcNullRTSFormInputFactory', s, jnew, [],
    [ret(alloc('JcNullRTSFormInputFactory', jinit_JcNullRTSFormInputFactory, [], false))]).

jmethod('JcNullRTSFormInputFactory', i, jinit_JcNullRTSFormInputFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullRTSFormInputFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullRTSFormInputFactory', 'SINGLETON'))]).

