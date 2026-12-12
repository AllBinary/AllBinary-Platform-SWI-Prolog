% Generated Code Do Not Modify

jclass('JcAnalogControllerConfigurationFactory', 'JObject', [], [f_SCALE_FACTOR = 0, f_SCALE_VALUE = 0, f_available = false, f_analogControllerConfigurationEvent = null], ['instance' = null], 'org.allbinary.android.input.motion', class).

jmethod('JcAnalogControllerConfigurationFactory', s, jclinit, [],
    [nop,
        set(sf('JcAnalogControllerConfigurationFactory', 'instance'), new('JcAnalogControllerConfigurationFactory', []))]).

    
jmethod('JcAnalogControllerConfigurationFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAnalogControllerConfigurationFactory', 'instance'))]).

    
jmethod('JcAnalogControllerConfigurationFactory', s, jnew, [],
    [ret(alloc('JcAnalogControllerConfigurationFactory', jinit_JcAnalogControllerConfigurationFactory, [], false))]).

jmethod('JcAnalogControllerConfigurationFactory', i, jinit_JcAnalogControllerConfigurationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SCALE_FACTOR), fld(scall('JcScaleFactorFactory', jm_getInstance, []), f_DEFAULT_SCALE_FACTOR)),
        set(fld(this, f_SCALE_VALUE), fld(scall('JcScaleFactorFactory', jm_getInstance, []), f_DEFAULT_SCALE_VALUE)),
        set(fld(this, f_analogControllerConfigurationEvent), new('JcAnalogControllerConfigurationEvent', [this]))]).

    
jmethod('JcAnalogControllerConfigurationFactory', i, jm_isAvailable, [],
    [nop,
        ret(fld(this, f_available))]).

    
jmethod('JcAnalogControllerConfigurationFactory', i, jm_setAvailable, [l_available],
    [nop,
        set(fld(this, f_available), l_available),
        do(send(scall('JcAnalogControllerConfigurationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_analogControllerConfigurationEvent)]))]).

