% Generated Code Do Not Modify

jclass('JcTransformsGeneratorUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.visual.transform.generator', class).

jmethod('JcTransformsGeneratorUtil', s, jclinit, [],
    [nop,
        set(sf('JcTransformsGeneratorUtil', 'instance'), new('JcTransformsGeneratorUtil', []))]).

    
jmethod('JcTransformsGeneratorUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformsGeneratorUtil', 'instance'))]).

    
jmethod('JcTransformsGeneratorUtil', s, jnew, [],
    [ret(alloc('JcTransformsGeneratorUtil', jinit_JcTransformsGeneratorUtil, [], false))]).

jmethod('JcTransformsGeneratorUtil', i, jinit_JcTransformsGeneratorUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransformsGeneratorUtil', i, jm_generateComponentsFromObjectConfig, [l_abeClientInformation, l_transformInfoInterface, l_group],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Started Group: "), str(l_group)), this, "generateComponentsFromObjectConfig(2)"]))], []),
        local(l_transformInfoObjectConfigInterface, send(l_transformInfoInterface, jm_getObjectConfigInterface, [])),
        local(l_result, send(this, jm_generateComponentsFromObjectConfig, [l_abeClientInformation, l_transformInfoObjectConfigInterface, l_transformInfoInterface, l_group])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("End Group: "), str(l_group)), this, "generateComponentsFromObjectConfig(2)"]))], []),
        ret(l_result)]).

    
jmethod('JcTransformsGeneratorUtil', i, jm_generateComponentsFromObjectConfig, [l_abeClientInformation, l_transformInfoObjectConfigInterface, l_transformInfoInterface, l_group],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Started Group: "), str(l_group)), this, "generateComponentsFromObjectConfig()"]))], []),
        local(l_transformInfoObjectConfigComponentVector, send(l_transformInfoObjectConfigInterface, jm_getTransformsGroup, [l_group])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Processing "])),
            do(send(l_stringBuffer, jm_appendint, [send(l_transformInfoObjectConfigComponentVector, jm_size, [])])),
            do(send(l_stringBuffer, jm_append, [" Components Group: "])),
            do(send(l_stringBuffer, jm_append, [l_group])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "generateComponentsFromObjectConfig()"]))], []),
        if(cmp(lt, send(l_transformInfoObjectConfigComponentVector, jm_size, []), 1), [
            throw(new('JcException', ["No Pages Generated For Template."]))], []),
        local(l_size, send(l_transformInfoObjectConfigComponentVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_transformInfoObjectConfigComponent, send(l_transformInfoObjectConfigComponentVector, jm_get, [l_index])),
            do(send(scall('JcTransformGeneratorUtil', jm_getInstance, []), jm_generate, [l_abeClientInformation, l_transformInfoObjectConfigComponent, l_transformInfoInterface]))]),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Done Group: "), str(l_group)), this, "generateComponentsFromObjectConfig()"]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["<!-- Generated all template views successfully for View: "])),
        do(send(l_stringBuffer, jm_append, [send(l_transformInfoInterface, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, ["-->"])),
        ret(send(l_stringBuffer, jm_toString, []))]).

