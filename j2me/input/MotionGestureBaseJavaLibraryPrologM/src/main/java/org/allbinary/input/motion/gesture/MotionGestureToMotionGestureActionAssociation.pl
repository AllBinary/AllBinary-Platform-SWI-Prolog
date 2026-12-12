% Generated Code Do Not Modify

jclass('JcMotionGestureToMotionGestureActionAssociation', 'JObject', [], [f_list = null, f_motionGestureAction = null], [], 'org.allbinary.input.motion.gesture', class).

jmethod('JcMotionGestureToMotionGestureActionAssociation', s, jclinit, [],
    [nop]).

    
jmethod('JcMotionGestureToMotionGestureActionAssociation', s, jnew, [l_list, l_commandAction],
    [ret(alloc('JcMotionGestureToMotionGestureActionAssociation', jinit_JcMotionGestureToMotionGestureActionAssociation, [l_list, l_commandAction], false))]).

jmethod('JcMotionGestureToMotionGestureActionAssociation', i, jinit_JcMotionGestureToMotionGestureActionAssociation, [l_list, l_commandAction],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), l_list),
        set(fld(this, f_motionGestureAction), l_commandAction)]).

    
jmethod('JcMotionGestureToMotionGestureActionAssociation', i, jm_getMotionGesture, [],
    [nop,
        ret(fld(this, f_list))]).

    
jmethod('JcMotionGestureToMotionGestureActionAssociation', i, jm_setMotionGestures, [l_list],
    [nop,
        set(fld(this, f_list), l_list)]).

    
jmethod('JcMotionGestureToMotionGestureActionAssociation', i, jm_getCommandAction, [],
    [nop,
        ret(fld(this, f_motionGestureAction))]).

    
jmethod('JcMotionGestureToMotionGestureActionAssociation', i, jm_setMotionGestureAction, [l_commandAction],
    [nop,
        set(fld(this, f_motionGestureAction), l_commandAction)]).

    
jmethod('JcMotionGestureToMotionGestureActionAssociation', i, jm_isMotionGestureArrayEquals, [l_aList],
    [nop,
        local(l_size, send(l_aList, jm_size, [])),
        if(ne(send(fld(this, f_list), jm_size, []), l_size), [
            ret(false)], []),
        for([local(l_i, bin(i, sub, l_size, 1))], cmp(ge, l_i, 0), [do(pre(l_i, i, -1))], [
            if(ne(idx(fld(l_aList, f_objectArray), l_i), idx(fld(fld(this, f_list), f_objectArray), l_i)), [
                ret(false)], [])]),
        ret(true)]).

