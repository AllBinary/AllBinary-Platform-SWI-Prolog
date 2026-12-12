% Generated Code Do Not Modify

jclass('JcBasicGameResources', 'JObject', [], [f_logUtil = null, f_RESOURCE = null, f_RESOURCE_DESTROY = null], ['stringBuffer' = null], 'org.allbinary.game.layer.resources', class).

jmethod('JcBasicGameResources', s, jclinit, [],
    [nop,
        set(sf('JcBasicGameResources', 'stringBuffer'), new('JcStringMaker', []))]).

    
jmethod('JcBasicGameResources', s, jnew, [],
    [ret(alloc('JcBasicGameResources', jinit_JcBasicGameResources, [], false))]).

jmethod('JcBasicGameResources', i, jinit_JcBasicGameResources, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_RESOURCE), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_RESOURCE_DESTROY), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcBasicGameResources', i, jm_init, [l_ROOT, l_SIZE],
    [nop,
        try([
            local(l_scale, send(send(fld(scall('JcGameConfigurationCentral', jm_getInstance, []), f_SCALE), jm_getValue, []), jm_intValue, [])),
            if(and(cmp(gt, l_scale, 1), cmp(lt, bin(i, sub, l_scale, 1), alen(l_SIZE))), [
                do(send(this, jm_append, [l_ROOT, idx(l_SIZE, bin(i, sub, l_scale, 1))]))], [
                throw(new('JcException', [send(send(send(new('JcStringMaker', []), jm_append, ["Invalid Value: "]), jm_appendint, [l_scale]), jm_toString, [])]))])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_INIT), l_e]))])], none)]).

    
jmethod('JcBasicGameResources', i, jm_append, [l_ROOT, l_sizeString],
    [nop,
        local(l_DESTROY, "_destroy"),
        local(l_string, send(this, jm_getString, [])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_delete, [0, send(sf('JcBasicGameResources', 'stringBuffer'), jm_length, [])])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_ROOT])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_string])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_sizeString])),
        set(fld(this, f_RESOURCE), send(sf('JcBasicGameResources', 'stringBuffer'), jm_toString, [])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_delete, [0, send(sf('JcBasicGameResources', 'stringBuffer'), jm_length, [])])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_ROOT])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_DESTROY])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_string])),
        do(send(sf('JcBasicGameResources', 'stringBuffer'), jm_append, [l_sizeString])),
        set(fld(this, f_RESOURCE_DESTROY), send(sf('JcBasicGameResources', 'stringBuffer'), jm_toString, []))]).

    
jmethod('JcBasicGameResources', i, jm_getString, [],
    [nop,
        ret(send(scall('JcGameGraphicsResourceUtil', jm_getInstance, []), jm_getName, []))]).

