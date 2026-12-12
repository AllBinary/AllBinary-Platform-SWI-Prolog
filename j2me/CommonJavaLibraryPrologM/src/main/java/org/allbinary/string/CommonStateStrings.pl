% Generated Code Do Not Modify

jclass('JcCommonStateStrings', 'JObject', [], [f_CONTEXT = null, f_FINISH = null, f_CREATE = null, f_START = null, f_RESTART = null, f_RESUME = null, f_PAUSE = null, f_STOP = null, f_DESTROY = null, f_BIND = null, f_ON_SAVE_INSTANCE_STATE = null, f_ON_START_COMMAND = null], ['instance' = null], 'org.allbinary.string', class).

jmethod('JcCommonStateStrings', s, jclinit, [],
    [nop,
        set(sf('JcCommonStateStrings', 'instance'), new('JcCommonStateStrings', []))]).

jmethod('JcCommonStateStrings', s, jnew, [],
    [ret(alloc('JcCommonStateStrings', jinit_JcCommonStateStrings, [], false))]).

jmethod('JcCommonStateStrings', i, jinit_JcCommonStateStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_CONTEXT), "Context: "),
        set(fld(this, f_FINISH), "finish"),
        set(fld(this, f_CREATE), "onCreate"),
        set(fld(this, f_START), "onStart"),
        set(fld(this, f_RESTART), "onRestart"),
        set(fld(this, f_RESUME), "onResume"),
        set(fld(this, f_PAUSE), "onPause"),
        set(fld(this, f_STOP), "onStop"),
        set(fld(this, f_DESTROY), "onDestroy"),
        set(fld(this, f_BIND), "onBind"),
        set(fld(this, f_ON_SAVE_INSTANCE_STATE), "onSaveInstanceState"),
        set(fld(this, f_ON_START_COMMAND), "onStartCommand")]).

    
jmethod('JcCommonStateStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCommonStateStrings', 'instance'))]).

