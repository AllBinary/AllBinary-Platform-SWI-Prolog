% Generated Code Do Not Modify

jclass('JcUrlGlobalsViewFactory', 'JObject', [], [], [], 'org.allbinary.globals', class).

jmethod('JcUrlGlobalsViewFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcUrlGlobalsViewFactory', s, jnew, [],
    [ret(alloc('JcUrlGlobalsViewFactory', jinit_JcUrlGlobalsViewFactory, [], false))]).

jmethod('JcUrlGlobalsViewFactory', i, jinit_JcUrlGlobalsViewFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcUrlGlobalsViewFactory', s, jm_getInstance, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcUrlGlobalsView', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "GlobalsViewFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

