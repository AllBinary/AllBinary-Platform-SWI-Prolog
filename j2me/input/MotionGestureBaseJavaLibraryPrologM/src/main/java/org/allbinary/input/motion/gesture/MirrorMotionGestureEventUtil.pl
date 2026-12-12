% Generated Code Do Not Modify

jclass('JcMirrorMotionGestureEventUtil', 'JObject', [], [f_motionEventCircularPool = null], ['instance' = null], 'org.allbinary.input.motion.gesture', class).

jmethod('JcMirrorMotionGestureEventUtil', s, jclinit, [],
    [nop,
        set(sf('JcMirrorMotionGestureEventUtil', 'instance'), new('JcMirrorMotionGestureEventUtil', []))]).

    
jmethod('JcMirrorMotionGestureEventUtil', s, jnew, [],
    [ret(alloc('JcMirrorMotionGestureEventUtil', jinit_JcMirrorMotionGestureEventUtil, [], false))]).

jmethod('JcMirrorMotionGestureEventUtil', i, jinit_JcMirrorMotionGestureEventUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_motionEventCircularPool), scall('JcMotionEventCircularPool', jm_createPool, [sf('JcInteger', 'MAX_VALUE')]))]).

    
jmethod('JcMirrorMotionGestureEventUtil', i, jm_mirrorVerticle, [l_motionGestureEvent, l_halfWidth],
    [nop,
        local(l_event, send(fld(this, f_motionEventCircularPool), jm_getInstance, [send(l_motionGestureEvent, jm_getMotionGesture, [])])),
        local(l_previousNewX, send(this, jm_getNewX, [send(send(l_motionGestureEvent, jm_getPreviousPoint, []), jm_getX, []), l_halfWidth])),
        local(l_currentNewX, send(this, jm_getNewX, [send(send(l_motionGestureEvent, jm_getCurrentPoint, []), jm_getX, []), l_halfWidth])),
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        local(l_mirroredPreviousPoint, send(l_pointFactory, jm_createXY, [l_previousNewX, send(send(l_motionGestureEvent, jm_getPreviousPoint, []), jm_getY, [])])),
        local(l_mirroredCurrentPoint, send(l_pointFactory, jm_createXY, [l_currentNewX, send(send(l_motionGestureEvent, jm_getCurrentPoint, []), jm_getY, [])])),
        do(send(l_event, jm_setPreviousPoint, [l_mirroredPreviousPoint])),
        do(send(l_event, jm_setCurrentPoint, [l_mirroredCurrentPoint])),
        ret(l_event)]).

    
jmethod('JcMirrorMotionGestureEventUtil', i, jm_getNewX, [l_x, l_halfWidth],
    [nop,
        local(l_newX, 0),
        if(cmp(gt, l_x, l_halfWidth), [
            set(l_newX, bin(i, sub, l_halfWidth, bin(i, sub, l_x, l_halfWidth)))], [
            set(l_newX, bin(i, add, l_halfWidth, bin(i, sub, l_halfWidth, l_x)))]),
        ret(l_newX)]).

    
jmethod('JcMirrorMotionGestureEventUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMirrorMotionGestureEventUtil', 'instance'))]).

