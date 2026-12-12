% Generated Code Do Not Modify

jclass('JcGameKeyCompleteMotionGestureInputEventFactory', 'JObject', [], [f_logUtil = null, f_eventList = null], ['SINGLETON' = null], 'org.allbinary.game.input.motion.action', class).

jmethod('JcGameKeyCompleteMotionGestureInputEventFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameKeyCompleteMotionGestureInputEventFactory', 'SINGLETON'), new('JcGameKeyCompleteMotionGestureInputEventFactory', []))]).

jmethod('JcGameKeyCompleteMotionGestureInputEventFactory', s, jnew, [],
    [ret(alloc('JcGameKeyCompleteMotionGestureInputEventFactory', jinit_JcGameKeyCompleteMotionGestureInputEventFactory, [], false))]).

jmethod('JcGameKeyCompleteMotionGestureInputEventFactory', i, jinit_JcGameKeyCompleteMotionGestureInputEventFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_eventList), new('JcBasicArrayListD', []))]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEventFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameKeyCompleteMotionGestureInputEventFactory', 'SINGLETON'))]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEventFactory', i, jm_add, [l_gameKeyCompleteMotionGestureInputEvent],
    [nop,
        do(send(fld(this, f_eventList), jm_add, [l_gameKeyCompleteMotionGestureInputEvent]))]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEventFactory', i, jm_updateAll, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_appendint, [send(fld(this, f_eventList), jm_size, [])]), jm_toString, []), this, "updateAll"])),
        for([local(l_index, bin(i, sub, send(fld(this, f_eventList), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_gameKeyCompleteMotionGestureInputEvent, idx(fld(fld(this, f_eventList), f_objectArray), l_index)),
            do(send(l_gameKeyCompleteMotionGestureInputEvent, jm_update, []))])]).

