% Generated Code Do Not Modify

jclass('JcVectorExplosionGenerator', 'JObject', [], [f_RANDOM = null, f_ROTATION = null, f_vectorAnimationUtil = null, f_randomRotationFactory = null], ['instance' = null], 'org.allbinary.animation', class).

jmethod('JcVectorExplosionGenerator', s, jclinit, [],
    [nop,
        set(sf('JcVectorExplosionGenerator', 'instance'), new('JcVectorExplosionGenerator', []))]).

    
jmethod('JcVectorExplosionGenerator', s, jm_getInstance, [],
    [nop,
        ret(sf('JcVectorExplosionGenerator', 'instance'))]).

    
jmethod('JcVectorExplosionGenerator', s, jnew, [],
    [ret(alloc('JcVectorExplosionGenerator', jinit_JcVectorExplosionGenerator, [], false))]).

jmethod('JcVectorExplosionGenerator', i, jinit_JcVectorExplosionGenerator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_RANDOM), new('JcVectorExplosionType', [])),
        set(fld(this, f_ROTATION), new('JcVectorExplosionType', [])),
        set(fld(this, f_vectorAnimationUtil), scall('JcVectorAnimationUtil', jm_getInstance, [])),
        set(fld(this, f_randomRotationFactory), scall('JcRandomRotationFactory', jm_getInstance, []))]).

    
jmethod('JcVectorExplosionGenerator', i, jm_createList, [l_list, l_howMuch, l_type],
    [nop,
        local(l_point, null),
        local(l_size, send(l_list, jm_size, [])),
        local(l_points, newarr([l_size, 2], 0)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_point, idx(fld(l_list, f_objectArray), l_index)),
            set(idx(idx(l_points, l_index), 0), send(l_point, jm_getX, [])),
            set(idx(idx(l_points, l_index), 1), send(l_point, jm_getY, []))]),
        ret(send(this, jm_createListFromPoints, [l_list, l_points, l_howMuch, l_type]))]).

    
jmethod('JcVectorExplosionGenerator', i, jm_getInstance, [l_points, l_howMuch, l_type],
    [nop,
        local(l_pointsBasicArrayList, send(this, jm_getInstanceStartFrame, [l_points, l_howMuch, l_type, true])),
        local(l_tempBasicArrayList, idx(fld(l_pointsBasicArrayList, f_objectArray), 0)),
        local(l_newPoints, send(fld(this, f_vectorAnimationUtil), jm_toAnimationArrayFromListOfPointListWithPointsPerFrame, [l_pointsBasicArrayList, send(l_tempBasicArrayList, jm_size, [])])),
        ret(l_newPoints)]).

    
jmethod('JcVectorExplosionGenerator', i, jm_getInstanceStartFrame, [l_points, l_howMuch, l_type, l_startFrame],
    [nop,
        try([
            local(l_pointsBasicArrayList, new('JcBasicArrayListS', [l_howMuch])),
            do(send(l_pointsBasicArrayList, jm_add, [send(this, jm_createPointsBasicArrayList, [l_points])])),
            local(l_frameIndex, 0),
            local(l_tempBasicArrayList, null),
            local(l_pointBasicArrayList, null),
            while(cmp(lt, l_frameIndex, l_howMuch), [
                set(l_tempBasicArrayList, idx(fld(l_pointsBasicArrayList, f_objectArray), l_frameIndex)),
                set(l_pointBasicArrayList, send(this, jm_createListFromPoints, [l_tempBasicArrayList, l_points, l_howMuch, l_type])),
                do(send(l_pointsBasicArrayList, jm_add, [l_pointBasicArrayList])),
                do(pre(l_frameIndex, i, 1))]),
            if(not(l_startFrame), [
                do(send(l_pointsBasicArrayList, jm_removeAt, [0]))], []),
            ret(l_pointsBasicArrayList)], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcVectorExplosionGenerator', i, jm_createListFromPoints, [l_tempBasicArrayList, l_points, l_howMuch, l_type],
    [nop,
        local(l_index, 0),
        local(l_pointBasicArrayList, new('JcBasicArrayListD', [])),
        local(l_sectionBasicArrayList, null),
        while(cmp(lt, l_index, alen(l_points)), [
            set(l_sectionBasicArrayList, new('JcBasicArrayListD', [])),
            while(ne(idx(idx(l_points, l_index), 0), 1000), [
                do(send(l_sectionBasicArrayList, jm_add, [idx(fld(l_tempBasicArrayList, f_objectArray), l_index)])),
                do(pre(l_index, i, 1)),
                if(cmp(ge, l_index, alen(l_points)), [
                    break], [])]),
            set(l_sectionBasicArrayList, scall('JcRandomTranslation', jm_getInstance, [l_sectionBasicArrayList, l_howMuch])),
            if(eq(l_type, fld(this, f_ROTATION)), [
                set(l_sectionBasicArrayList, send(fld(this, f_randomRotationFactory), jm_getInstanceList, [l_sectionBasicArrayList, l_howMuch]))], []),
            local(l_size, send(l_sectionBasicArrayList, jm_size, [])),
            for([local(l_index2, 0)], cmp(lt, l_index2, l_size), [do(pre(l_index2, i, 1))], [
                do(send(l_pointBasicArrayList, jm_add, [idx(fld(l_sectionBasicArrayList, f_objectArray), l_index2)]))]),
            if(cmp(ge, l_index, alen(l_points)), [
                break], [
                if(eq(idx(idx(l_points, l_index), 0), 1000), [
                do(send(l_pointBasicArrayList, jm_add, [idx(fld(l_tempBasicArrayList, f_objectArray), l_index)])),
                do(pre(l_index, i, 1))], [])])]),
        ret(l_pointBasicArrayList)]).

    
jmethod('JcVectorExplosionGenerator', i, jm_createPointsBasicArrayList, [l_points],
    [nop,
        if(eq(alen(l_points), 0), [
            throw(new('JcException', ["Not Points Provided"]))], []),
        local(l_firstPointBasicArrayList, new('JcBasicArrayListS', [alen(l_points)])),
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_points)), [do(pre(l_index, i, 1))], [
            do(send(l_firstPointBasicArrayList, jm_add, [send(l_pointFactory, jm_createXY, [idx(idx(l_points, l_index), 0), idx(idx(l_points, l_index), 1)])]))]),
        ret(l_firstPointBasicArrayList)]).

