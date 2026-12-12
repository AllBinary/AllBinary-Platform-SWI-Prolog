% Generated Code Do Not Modify

jclass('JcMotionGestureEvent', 'JcAllBinaryEventObject', [], [f_motionGesture = null, f_id = 0, f_previousPoint = null, f_currentPoint = null, f_commonLabels = null], ['PREVIOUS' = null, 'HASHCODE' = null], 'org.allbinary.input.motion.gesture.observer', class).

jmethod('JcMotionGestureEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, [])),
        set(sf('JcMotionGestureEvent', 'PREVIOUS'), " Previous: "),
        set(sf('JcMotionGestureEvent', 'HASHCODE'), " hashcode: ")]).

    
jmethod('JcMotionGestureEvent', s, jnew, [l_source, l_id, l_motionGesture],
    [ret(alloc('JcMotionGestureEvent', jinit_JcMotionGestureEvent, [l_source, l_id, l_motionGesture], false))]).

jmethod('JcMotionGestureEvent', i, jinit_JcMotionGestureEvent, [l_source, l_id, l_motionGesture],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_source])),
        set(fld(this, f_motionGesture), fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_NO_MOTION)),
        set(fld(this, f_previousPoint), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO)),
        set(fld(this, f_currentPoint), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO)),
        set(fld(this, f_commonLabels), scall('JcCommonLabels', jm_getInstance, [])),
        set(fld(this, f_id), l_id),
        do(send(this, jm_setMotionGesture, [l_motionGesture]))]).

    
jmethod('JcMotionGestureEvent', i, jm_getMotionGesture, [],
    [nop,
        ret(fld(this, f_motionGesture))]).

    
jmethod('JcMotionGestureEvent', i, jm_setMotionGesture, [l_motionGesture],
    [nop,
        set(fld(this, f_motionGesture), l_motionGesture)]).

    
jmethod('JcMotionGestureEvent', i, jm_getPreviousPoint, [],
    [nop,
        ret(fld(this, f_previousPoint))]).

    
jmethod('JcMotionGestureEvent', i, jm_setPreviousPoint, [l_previousPoint],
    [nop,
        set(fld(this, f_previousPoint), l_previousPoint)]).

    
jmethod('JcMotionGestureEvent', i, jm_getCurrentPoint, [],
    [nop,
        ret(fld(this, f_currentPoint))]).

    
jmethod('JcMotionGestureEvent', i, jm_setCurrentPoint, [l_currentPoint],
    [nop,
        set(fld(this, f_currentPoint), l_currentPoint)]).

    
jmethod('JcMotionGestureEvent', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [fld(this, f_motionGesture)])])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonLabels), f_CURRENT)])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [fld(this, f_currentPoint)])])),
        do(send(l_stringBuffer, jm_append, [sf('JcMotionGestureEvent', 'PREVIOUS')])),
        do(send(l_stringBuffer, jm_append, [send(l_stringUtil, jm_toString, [fld(this, f_previousPoint)])])),
        do(send(l_stringBuffer, jm_append, [sf('JcMotionGestureEvent', 'HASHCODE')])),
        do(send(l_stringBuffer, jm_appendint, [send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcMotionGestureEvent', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

