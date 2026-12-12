% Generated Code Do Not Modify

jclass('JcMidletActivityBase', 'JcActivity', ['JcGameFeatureListenerInterface', 'JcGameInitializedListenerInterface', 'JcSimpleProgressActivityInterface', 'JcKeyInputViewCompositeInterface', 'JcGenericMotionEventVerifyInterface'], [], [], 'org.allbinary.android.activity', class).

jmethod('JcMidletActivityBase', s, jclinit, [],
    [nop,
        do(scall('JcActivity', jclinit, []))]).

jmethod('JcMidletActivityBase', s, jnew, [],
    [ret(alloc('JcMidletActivityBase', jinit_JcMidletActivityBase, [], false))]).

jmethod('JcMidletActivityBase', i, jinit_JcMidletActivityBase, [],
    [do(nv(this, 'JcActivity', jinit_JcActivity, []))]).

    
jmethod('JcMidletActivityBase', i, jm_onGameFeatureChange, [l_gameFeatureEvent],
    [nop]).

    
jmethod('JcMidletActivityBase', i, jm_onEvent, [l_eventObject],
    [nop]).

    
jmethod('JcMidletActivityBase', i, jm_onGameInitialized, [l_gameInitializedEvent],
    [nop]).

    
jmethod('JcMidletActivityBase', i, jm_onSetProgress, [l_value, l_text],
    [nop]).

    
jmethod('JcMidletActivityBase', i, jm_onDismissProgress, [l_animationSequence],
    [nop]).

    
jmethod('JcMidletActivityBase', i, jm_onShowProgress, [l_indeterminate, l_animationSequence],
    [nop]).

    
jmethod('JcMidletActivityBase', i, jm_getRootView, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcMidletActivityBase', i, jm_getView, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcMidletActivityBase', i, jm_setKeyInputView, [l_keyInputView],
    [nop]).

    
jmethod('JcMidletActivityBase', i, jm_onGenericMotionEvent, [l_event],
    [nop,
        throw(new('JcRuntimeException', []))]).

