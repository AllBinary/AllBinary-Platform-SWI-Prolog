% Generated Code Do Not Modify

jclass('JcNullKeyInputViewComposite', 'JObject', ['JcKeyInputViewCompositeInterface'], [], ['NULL_KEY_INPUT_VIEW_COMPOSITE' = null], 'org.allbinary.android.activity', class).

jmethod('JcNullKeyInputViewComposite', s, jclinit, [],
    [nop,
        set(sf('JcNullKeyInputViewComposite', 'NULL_KEY_INPUT_VIEW_COMPOSITE'), new('JcNullKeyInputViewComposite', []))]).

jmethod('JcNullKeyInputViewComposite', s, jnew, [],
    [ret(alloc('JcNullKeyInputViewComposite', jinit_JcNullKeyInputViewComposite, [], false))]).

jmethod('JcNullKeyInputViewComposite', i, jinit_JcNullKeyInputViewComposite, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullKeyInputViewComposite', i, jm_setKeyInputView, [l_keyInputView],
    [nop]).

    
jmethod('JcNullKeyInputViewComposite', i, jm_getRootView, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullKeyInputViewComposite', i, jm_getView, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullKeyInputViewComposite', i, jm_runOnUiThread, [l_action],
    [nop]).

