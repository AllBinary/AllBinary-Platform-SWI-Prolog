% Generated Code Do Not Modify

jclass('JcScaleFactorFactory', 'JObject', [], [f_DEFAULT_SCALE_FACTOR = 0, f_DEFAULT_SCALE_VALUE = 0], ['instance' = null], 'org.allbinary.logic.math', class).

jmethod('JcScaleFactorFactory', s, jclinit, [],
    [nop,
        set(sf('JcScaleFactorFactory', 'instance'), new('JcScaleFactorFactory', []))]).

jmethod('JcScaleFactorFactory', s, jnew, [],
    [ret(alloc('JcScaleFactorFactory', jinit_JcScaleFactorFactory, [], false))]).

jmethod('JcScaleFactorFactory', i, jinit_JcScaleFactorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DEFAULT_SCALE_FACTOR), 10),
        set(fld(this, f_DEFAULT_SCALE_VALUE), 1024)]).

    
jmethod('JcScaleFactorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcScaleFactorFactory', 'instance'))]).

