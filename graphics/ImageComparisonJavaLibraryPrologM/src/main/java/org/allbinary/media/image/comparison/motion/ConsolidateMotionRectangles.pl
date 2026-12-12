% Generated Code Do Not Modify

jclass('JcConsolidateMotionRectangles', 'JcMotionRectangles', [], [f_logUtil = null], ['NAME' = null], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcConsolidateMotionRectangles', s, jclinit, [],
    [nop,
        do(scall('JcMotionRectangles', jclinit, [])),
        set(sf('JcConsolidateMotionRectangles', 'NAME'), "consolidatedMotionRectangles_")]).

    
jmethod('JcConsolidateMotionRectangles', s, jnew, [l_motionRectangles],
    [ret(alloc('JcConsolidateMotionRectangles', jinit_JcConsolidateMotionRectangles, [l_motionRectangles], false))]).

jmethod('JcConsolidateMotionRectangles', i, jinit_JcConsolidateMotionRectangles, [l_motionRectangles],
    [nop,
        do(nv(this, 'JcMotionRectangles', jinit_JcMotionRectangles, [sf('JcConsolidateMotionRectangles', 'NAME'), send(l_motionRectangles, jm_getImageComparisonResult, [])])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_vector, send(l_motionRectangles, jm_getVector, [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_motionRectangle, send(l_vector, jm_get, [l_index])),
            do(send(l_vector, jm_add, [send(l_motionRectangle, jm_clone, [])]))]),
        do(send(this, jm_consolidateMotionRectangles, []))]).

    
jmethod('JcConsolidateMotionRectangles', i, jm_consolidateMotionRectangles, [],
    [nop,
        local(l_vector, send(this, jm_getVector, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Start - Size Before: "), str(send(l_vector, jm_size, []))), this, "consolidateMotionRectangleConstraints"])),
        local(l_removeVector, new('JcBasicArrayListD', [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_motionRectangle, send(l_vector, jm_get, [l_index])),
            for([local(l_i, bin(i, add, l_index, 1))], cmp(lt, l_i, send(l_vector, jm_size, [])), [do(pre(l_i, i, 1))], [
                local(l_motionRectangle2, send(l_vector, jm_get, [l_i])),
                local(l_rectangle, send(l_motionRectangle, jm_getRectangle, [])),
                local(l_rectangle2, send(l_motionRectangle2, jm_getRectangle, [])),
                local(l_x2, bin(i, add, fld(l_rectangle, f_x), fld(l_rectangle, f_width))),
                local(l_y2, bin(i, add, fld(l_rectangle, f_y), fld(l_rectangle, f_height))),
                local(l_rightX, bin(i, add, fld(l_rectangle2, f_x), fld(l_rectangle2, f_width))),
                local(l_bottomY, bin(i, add, fld(l_rectangle2, f_y), fld(l_rectangle2, f_height))),
                if(and(and(and(cmp(le, fld(l_rectangle, f_x), fld(l_rectangle2, f_x)), cmp(le, fld(l_rectangle, f_y), fld(l_rectangle2, f_y))), cmp(ge, l_x2, l_rightX)), cmp(ge, l_y2, l_bottomY)), [
                    do(send(l_removeVector, jm_add, [l_motionRectangle2]))], [])])]),
        do(send(this, jm_remove, [l_removeVector]))]).

    
jmethod('JcConsolidateMotionRectangles', i, jm_remove, [l_removeVector],
    [nop,
        local(l_vector, send(this, jm_getVector, [])),
        local(l_size, send(l_removeVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_vector, jm_remove, [send(l_removeVector, jm_get, [l_index])]))])]).

