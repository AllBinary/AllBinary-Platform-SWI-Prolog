% Generated Code Do Not Modify

jclass('JcMotionInputMappingEventListener', 'JObject', ['JcInputMappingEventListenerInterface'], [], [], 'org.allbinary.game.input.mapping', class).

jmethod('JcMotionInputMappingEventListener', s, jclinit, [],
    [nop]).

jmethod('JcMotionInputMappingEventListener', s, jnew, [],
    [ret(alloc('JcMotionInputMappingEventListener', jinit_JcMotionInputMappingEventListener, [], false))]).

jmethod('JcMotionInputMappingEventListener', i, jinit_JcMotionInputMappingEventListener, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMotionInputMappingEventListener', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcMotionInputMappingEventListener', i, jm_onInputMappingEvent, [l_inputMappingEvent],
    [nop,
        do(send(scall('JcGameKeyCompleteMotionGestureInputEventFactory', jm_getInstance, []), jm_updateAll, [])),
        do(send(scall('JcBasicTouchInputFactory', jm_getInstance, []), jm_updateAll, [send(l_inputMappingEvent, jm_getInputToGameKeyMapping, [])]))]).

