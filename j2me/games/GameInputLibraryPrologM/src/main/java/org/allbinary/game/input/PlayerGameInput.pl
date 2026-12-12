% Generated Code Do Not Modify

jclass('JcPlayerGameInput', 'JcGameInput', ['JcGameKeyEventListenerInterface'], [f_gameInputStrings = null, f_playerInputId = 0], [], 'org.allbinary.game.input', class).

jmethod('JcPlayerGameInput', s, jclinit, [],
    [nop,
        do(scall('JcGameInput', jclinit, []))]).

    
jmethod('JcPlayerGameInput', s, jnew, [l_gameKeyEventList, l_removalGameKeyEventList, l_playerInputId],
    [ret(alloc('JcPlayerGameInput', jinit_JcPlayerGameInput, [l_gameKeyEventList, l_removalGameKeyEventList, l_playerInputId], false))]).

jmethod('JcPlayerGameInput', i, jinit_JcPlayerGameInput, [l_gameKeyEventList, l_removalGameKeyEventList, l_playerInputId],
    [nop,
        do(nv(this, 'JcGameInput', jinit_JcGameInput, [l_gameKeyEventList, l_removalGameKeyEventList])),
        set(fld(this, f_gameInputStrings), scall('JcGameInputStrings', jm_getInstance, [])),
        set(fld(this, f_playerInputId), l_playerInputId)]).

    
jmethod('JcPlayerGameInput', i, jm_onPressGameKeyEvent, [l_gameKeyEvent],
    [nop,
        do(send(this, jm_add, [l_gameKeyEvent])),
        do(send(this, jm_addForRemoval, [l_gameKeyEvent]))]).

    
jmethod('JcPlayerGameInput', i, jm_onDownGameKeyEvent, [l_gameKeyEvent],
    [nop,
        do(send(this, jm_add, [l_gameKeyEvent]))]).

    
jmethod('JcPlayerGameInput', i, jm_onDownKeyEvent, [l_gameKeyEvent],
    [nop,
        do(send(this, jm_add, [l_gameKeyEvent])),
        do(send(this, jm_addForRemoval, [l_gameKeyEvent]))]).

    
jmethod('JcPlayerGameInput', i, jm_onDownKey, [l_gameKeyEvent],
    [nop,
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, [send(l_gameKeyEvent, jm_toString, [])]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_ON_DOWN_GAME_KEY)]))]).

    
jmethod('JcPlayerGameInput', i, jm_onUpGameKeyEvent, [l_gameKeyEvent],
    [nop,
        do(send(this, jm_addForRemoval, [l_gameKeyEvent]))]).

    
jmethod('JcPlayerGameInput', i, jm_onUpKeyEvent, [l_gameKeyEvent],
    [nop]).

    
jmethod('JcPlayerGameInput', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcPlayerGameInput', i, jm_getPlayerInputId, [],
    [nop,
        ret(fld(this, f_playerInputId))]).

