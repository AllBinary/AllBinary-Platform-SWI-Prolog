% Generated Code Do Not Modify

jclass('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', 'JcFeaturedResourceFactory', [], [], ['INSTANCE' = null], 'org.allbinary.animation', class).

jmethod('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcFeaturedResourceFactory', jclinit, [])),
        set(sf('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', 'INSTANCE'), new('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', []))]).

    
jmethod('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', s, jnew, [],
    [ret(alloc('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jinit_JcFeaturedAnimationInterfaceFactoryInterfaceFactory, [], false))]).

jmethod('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', i, jinit_JcFeaturedAnimationInterfaceFactoryInterfaceFactory, [],
    [nop,
        do(nv(this, 'JcFeaturedResourceFactory', jinit_JcFeaturedResourceFactory, []))]).

    
jmethod('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', 'INSTANCE'))]).

    
jmethod('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', i, jm_getRectangle, [l_resource],
    [nop,
        ret(send(this, jm_getRectangleXY, [l_resource, 0, 0]))]).

    
jmethod('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', i, jm_getRectangleXY, [l_resource, l_x, l_y],
    [nop,
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        local(l_list, send(this, jm_getList, [])),
        local(l_scale, send(send(fld(scall('JcGameConfigurationCentral', jm_getInstance, []), f_SCALE), jm_getValue, []), jm_intValue, [])),
        local(l_size, send(send(this, jm_getList, []), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_featureInterface, idx(fld(l_list, f_objectArray), l_index)),
            if(send(l_featureInterface, jm_isFeature, []), [
                local(l_rectangle, send(l_featureInterface, jm_getRectangle, [l_resource])),
                if(ne(l_rectangle, sf('JcRectangleFactory', 'SINGLETON')), [
                    ret(new('JcRectangle', [send(l_pointFactory, jm_createXY, [l_x, l_y]), bin(i, shr, bin(i, mul, send(l_rectangle, jm_getWidth, []), l_scale), 1), bin(i, shr, bin(i, mul, send(l_rectangle, jm_getHeight, []), l_scale), 1)]))], [])], [])]),
        throw(new('JcException', [send(send(send(new('JcStringMaker', []), jm_append, ["No rectangle available for current feature selection or Resource: "]), jm_append, [l_resource]), jm_toString, [])]))]).

    
jmethod('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', i, jm_getProcedural, [l_resource],
    [nop,
        ret(send(this, jm_getBasicAnimationInterfaceFactoryInstance, [l_resource]))]).

    
jmethod('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', i, jm_get, [l_resource],
    [nop,
        ret(send(this, jm_getBasicAnimationInterfaceFactoryInstance, [l_resource]))]).

    
jmethod('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', i, jm_getBasicAnimationInterfaceFactoryInstance, [l_resource],
    [nop,
        local(l_list, send(this, jm_getList, [])),
        local(l_resourceTypeAvailableList, new('JcBasicArrayListD', [])),
        local(l_size, send(send(this, jm_getList, []), jm_size, [])),
        local(l_featureInterface, null),
        local(l_animationInterfaceFactoryInterface, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_featureInterface, idx(fld(l_list, f_objectArray), l_index)),
            if(send(l_featureInterface, jm_isFeature, []), [
                do(send(l_resourceTypeAvailableList, jm_add, [l_featureInterface])),
                set(l_animationInterfaceFactoryInterface, send(l_featureInterface, jm_getBasicAnimationInterfaceFactoryInstance, [l_resource])),
                if(ne(l_animationInterfaceFactoryInterface, sf('JcNullAnimationFactory', 'NULL_NOT_FOR_USE_ANIMATION_FACTORY')), [
                    ret(l_animationInterfaceFactoryInterface)], [])], [])]),
        if(cmp(gt, send(l_resourceTypeAvailableList, jm_size, []), 0), [
            local(l_NO_ANIMATION_AVAILABLE_FROM, "No animation available from: "),
            local(l_FOR_FACTORIES, " factories: "),
            local(l_FOR_RESOURCE, " for Resource: "),
            local(l_HAS_KEY, " has: "),
            local(l_RESOURCES_LABEL, " resources "),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [l_NO_ANIMATION_AVAILABLE_FROM])),
            do(send(l_stringBuffer, jm_appendint, [send(l_resourceTypeAvailableList, jm_size, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_FORWARD_SLASH)])),
            do(send(l_stringBuffer, jm_appendint, [l_size])),
            do(send(l_stringBuffer, jm_append, [l_FOR_FACTORIES])),
            local(l_size2, send(l_resourceTypeAvailableList, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
                do(send(l_stringBuffer, jm_append, [send(send(l_resourceTypeAvailableList, jm_get, [l_index]), jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)]))]),
            do(send(l_stringBuffer, jm_append, [l_FOR_RESOURCE])),
            do(send(l_stringBuffer, jm_append, [l_resource])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
                set(l_featureInterface, idx(fld(l_list, f_objectArray), l_index)),
                if(send(l_featureInterface, jm_isFeature, []), [
                    do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_featureInterface])])),
                    do(send(l_stringBuffer, jm_append, [l_HAS_KEY])),
                    do(send(l_stringBuffer, jm_appendint, [send(send(l_featureInterface, jm_getHashtable, []), jm_size, [])])),
                    do(send(l_stringBuffer, jm_append, [l_RESOURCES_LABEL]))], [])]),
            throw(new('JcException', [send(l_stringBuffer, jm_toString, [])]))], [
            local(l_stringBuffer, new('JcStringMaker', [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_featureInterface, idx(fld(l_list, f_objectArray), l_index)),
                do(send(l_stringBuffer, jm_append, [send(l_featureInterface, jm_toString, [])])),
                do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]))]),
            local(l_result, send(l_stringBuffer, jm_toString, [])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            throw(new('JcException', [send(send(send(send(send(l_stringBuffer, jm_append, ["No feature resource type available for Resource: "]), jm_append, [l_resource]), jm_append, [" Resource Factories Available: "]), jm_append, [l_result]), jm_toString, [])]))])]).

