% Generated Code Do Not Modify

jclass('JcToastUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.android', class).

jclass('JcToastUtil_MakeToast', 'JObject', ['JcRunnable'], [f_context = null, f_string = null, f_time = 0], [], 'org.allbinary.android', class).

jmethod('JcToastUtil_MakeToast', s, jclinit, [],
    [nop]).

        
jmethod('JcToastUtil_MakeToast', s, jnew, [l_context, l_string, l_time],
    [ret(alloc('JcToastUtil_MakeToast', jinit_JcToastUtil_MakeToast, [l_context, l_string, l_time], false))]).

jmethod('JcToastUtil_MakeToast', i, jinit_JcToastUtil_MakeToast, [l_context, l_string, l_time],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
            set(fld(this, f_context), l_context),
            set(fld(this, f_string), l_string),
            set(fld(this, f_time), l_time)]).

        
jmethod('JcToastUtil_MakeToast', i, jm_run, [],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            try([
                do(send(scall('JcToast', jm_makeText, [fld(this, f_context), fld(this, f_string), fld(this, f_time)]), jm_show, []))], [c(['JcException'], l_e, [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

jmethod('JcToastUtil', s, jclinit, [],
    [nop,
        set(sf('JcToastUtil', 'instance'), new('JcToastUtil', []))]).

jmethod('JcToastUtil', s, jnew, [],
    [ret(alloc('JcToastUtil', jinit_JcToastUtil, [], false))]).

jmethod('JcToastUtil', i, jinit_JcToastUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcToastUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcToastUtil', 'instance'))]).

    
jmethod('JcToastUtil', i, jm_makeToast, [l_view, l_context, l_message, l_time],
    [nop,
        do(send(l_view, jm_post, [new('JcToastUtil_MakeToast', [l_context, l_message, l_time])]))]).

