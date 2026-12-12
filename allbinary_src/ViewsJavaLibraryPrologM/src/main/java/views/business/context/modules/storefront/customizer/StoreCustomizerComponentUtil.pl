% Generated Code Do Not Modify

jclass('JcStoreCustomizerComponentUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'views.business.context.modules.storefront.customizer', class).

jmethod('JcStoreCustomizerComponentUtil', s, jclinit, [],
    [nop,
        set(sf('JcStoreCustomizerComponentUtil', 'instance'), new('JcStoreCustomizerComponentUtil', []))]).

    
jmethod('JcStoreCustomizerComponentUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreCustomizerComponentUtil', 'instance'))]).

    
jmethod('JcStoreCustomizerComponentUtil', s, jnew, [],
    [ret(alloc('JcStoreCustomizerComponentUtil', jinit_JcStoreCustomizerComponentUtil, [], false))]).

jmethod('JcStoreCustomizerComponentUtil', i, jinit_JcStoreCustomizerComponentUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStoreCustomizerComponentUtil', i, jm_generate, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Generating Modified Views For: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "generateModifiedViews()"]))], []),
        local(l_customizerUtil, scall('JcCustomizerUtil', jm_getInstance, [])),
        local(l_allCustomizedViews, send(l_customizerUtil, jm_getTransformInfoObjectConfigGroupComponentNodes, [l_transformInfoInterface])),
        local(l_size, send(l_allCustomizedViews, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_nextTransformInfoInterface, send(l_allCustomizedViews, jm_get, [l_index])),
            local(l_allViewsToBeModified, send(l_customizerUtil, jm_getTransformInfoObjectConfigComponentNodesToCustomize, [l_transformInfoInterface, l_nextTransformInfoInterface])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("View or component that was modified by a Customizer: "), str(send(l_nextTransformInfoInterface, jm_getName, []))), this, "generateModifiedViews()"]))], []),
            do(send(this, jm_generate, [l_abeClientInformation, l_transformInfoInterface, l_allViewsToBeModified]))]),
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcStoreCustomizerComponentUtil', i, jm_generate, [l_abeClientInformation, l_transformInfoInterface, l_allViewsToBeModifiedVector],
    [nop,
        local(l_customizerUtil, scall('JcCustomizerUtil', jm_getInstance, [])),
        local(l_size, send(l_allViewsToBeModifiedVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_nextTransformInfoInterface, send(l_allViewsToBeModifiedVector, jm_get, [l_index])),
            local(l_specifiedTransformInfoInterface, send(l_customizerUtil, jm_getTransformInfoInterfaceToCustomize, [l_transformInfoInterface, l_nextTransformInfoInterface])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Retrieved: "), str(send(l_specifiedTransformInfoInterface, jm_getName, []))), this, "generateModifiedViews()"]))], []),
            do(send(scall('JcTransformGeneratorUtil', jm_getInstance, []), jm_generate, [l_abeClientInformation, l_nextTransformInfoInterface, l_specifiedTransformInfoInterface]))])]).

