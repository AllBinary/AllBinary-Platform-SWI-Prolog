% Generated Code Do Not Modify

jclass('JcFeaturedResourceRelativeRelationshipFactory', 'JcFeaturedResourceFactory', [], [f_basicArrayListUtil = null], ['INSTANCE' = null], 'org.allbinary.game.resource', class).

jmethod('JcFeaturedResourceRelativeRelationshipFactory', s, jclinit, [],
    [nop,
        do(scall('JcFeaturedResourceFactory', jclinit, [])),
        set(sf('JcFeaturedResourceRelativeRelationshipFactory', 'INSTANCE'), new('JcFeaturedResourceRelativeRelationshipFactory', []))]).

    
jmethod('JcFeaturedResourceRelativeRelationshipFactory', s, jnew, [],
    [ret(alloc('JcFeaturedResourceRelativeRelationshipFactory', jinit_JcFeaturedResourceRelativeRelationshipFactory, [], false))]).

jmethod('JcFeaturedResourceRelativeRelationshipFactory', i, jinit_JcFeaturedResourceRelativeRelationshipFactory, [],
    [nop,
        do(nv(this, 'JcFeaturedResourceFactory', jinit_JcFeaturedResourceFactory, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, []))]).

    
jmethod('JcFeaturedResourceRelativeRelationshipFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFeaturedResourceRelativeRelationshipFactory', 'INSTANCE'))]).

    
jmethod('JcFeaturedResourceRelativeRelationshipFactory', i, jm_getRelativeRelationshipList, [l_resource, l_layer],
    [nop,
        local(l_featureReleaseList, send(this, jm_getList, [])),
        local(l_size, send(send(this, jm_getList, []), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_featureInterface, idx(fld(l_featureReleaseList, f_objectArray), l_index)),
            if(send(l_featureInterface, jm_isFeature, []), [
                local(l_list, send(l_featureInterface, jm_getResourceRelativeRelationshipList, [l_resource])),
                if(ne(l_list, send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, [])), [
                    ret(send(this, jm_duplicate, [l_list, l_layer]))], [])], [])]),
        throw(new('JcException', [send(send(send(new('JcStringMaker', []), jm_append, ["Not available for current feature selection or Resource: "]), jm_append, [l_resource]), jm_toString, [])]))]).

    
jmethod('JcFeaturedResourceRelativeRelationshipFactory', i, jm_duplicate, [l_list, l_layer],
    [nop,
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        local(l_newList, new('JcBasicArrayListD', [])),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_relativeRelationship, idx(fld(l_list, f_objectArray), l_index)),
            do(send(l_newList, jm_add, [new('JcRelativeLayerRelationship', [l_layer, send(l_pointFactory, jm_createXY, [send(l_relativeRelationship, jm_getX, []), send(l_relativeRelationship, jm_getY, [])]), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])])]))]),
        ret(l_newList)]).

