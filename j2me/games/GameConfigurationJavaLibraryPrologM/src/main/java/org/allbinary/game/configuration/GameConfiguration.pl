% Generated Code Do Not Modify

jclass('JcGameConfiguration', 'JObject', [], [f_name = null, f_defaultValue = null, f_value = null, f_minValue = null, f_maxValue = null, f_modifiable = null], ['MIN_VALUE' = null], 'org.allbinary.game.configuration', class).

jmethod('JcGameConfiguration', s, jclinit, [],
    [nop,
        set(sf('JcGameConfiguration', 'MIN_VALUE'), sf('JcInteger', 'MIN_VALUE'))]).

    
jmethod('JcGameConfiguration', s, jnew, [l_name, l_defaultValue, l_minValue, l_maxValue],
    [ret(alloc('JcGameConfiguration', jinit_JcGameConfiguration, [l_name, l_defaultValue, l_minValue, l_maxValue], false))]).

jmethod('JcGameConfiguration', i, jinit_JcGameConfiguration, [l_name, l_defaultValue, l_minValue, l_maxValue],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_defaultValue), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [0])),
        set(fld(this, f_value), sf('JcGameConfiguration', 'MIN_VALUE')),
        set(fld(this, f_minValue), fld(this, f_defaultValue)),
        set(fld(this, f_maxValue), fld(this, f_defaultValue)),
        set(fld(this, f_modifiable), fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE)),
        do(send(this, jm_setName, [l_name])),
        do(send(this, jm_setDefaultValue, [l_defaultValue])),
        set(fld(this, f_value), send(this, jm_getDefaultValue, [])),
        do(send(this, jm_setMinValue, [l_minValue])),
        do(send(this, jm_setMaxValue, [l_maxValue])),
        do(send(send(scall('JcGameConfigurationSingleton', jm_getInstance, []), jm_getHashtable, []), jm_put, [send(this, jm_getName, []), this]))]).

    
jmethod('JcGameConfiguration', i, jm_setValue, [l_value],
    [nop,
        if(ne(fld(this, f_value), l_value), [
            local(l_oldValue, fld(this, f_value)),
            set(fld(this, f_value), l_value),
            do(send(scall('JcGameFeatureEventHandler', jm_getInstance, []), jm_fireEvent, [new('JcGameFeatureEvent', [this, send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_name)]), jm_append, [" value: from: "]), jm_appendint, [send(l_oldValue, jm_intValue, [])]), jm_append, [" to "]), jm_appendint, [send(fld(this, f_value), jm_intValue, [])]), jm_toString, [])])]))], [])]).

    
jmethod('JcGameConfiguration', i, jm_getValue, [],
    [nop,
        ret(fld(this, f_value))]).

    
jmethod('JcGameConfiguration', i, jm_setMaxValue, [l_maxValue],
    [nop,
        set(fld(this, f_maxValue), l_maxValue)]).

    
jmethod('JcGameConfiguration', i, jm_getMaxValue, [],
    [nop,
        ret(fld(this, f_maxValue))]).

    
jmethod('JcGameConfiguration', i, jm_setMinValue, [l_minValue],
    [nop,
        set(fld(this, f_minValue), l_minValue)]).

    
jmethod('JcGameConfiguration', i, jm_getMinValue, [],
    [nop,
        ret(fld(this, f_minValue))]).

    
jmethod('JcGameConfiguration', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcGameConfiguration', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcGameConfiguration', i, jm_setDefaultValue, [l_defaultValue],
    [nop,
        set(fld(this, f_defaultValue), l_defaultValue)]).

    
jmethod('JcGameConfiguration', i, jm_getDefaultValue, [],
    [nop,
        ret(fld(this, f_defaultValue))]).

    
jmethod('JcGameConfiguration', i, jm_setDefault, [],
    [nop,
        do(send(this, jm_setValue, [send(this, jm_getDefaultValue, [])]))]).

    
jmethod('JcGameConfiguration', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Name: "])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_name)])),
        do(send(l_stringBuffer, jm_append, [" Min: "])),
        do(send(l_stringBuffer, jm_appendint, [send(send(this, jm_getMinValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [" Max: "])),
        do(send(l_stringBuffer, jm_appendint, [send(send(this, jm_getMaxValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [" Value: "])),
        do(send(l_stringBuffer, jm_appendint, [send(send(this, jm_getValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [" Default: "])),
        do(send(l_stringBuffer, jm_appendint, [send(send(this, jm_getDefaultValue, []), jm_intValue, [])])),
        do(send(l_stringBuffer, jm_append, [" Modifiable: "])),
        do(send(l_stringBuffer, jm_appendboolean, [send(send(this, jm_isModifiable, []), jm_booleanValue, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcGameConfiguration', i, jm_setModifiable, [l_modifiable],
    [nop,
        set(fld(this, f_modifiable), l_modifiable)]).

    
jmethod('JcGameConfiguration', i, jm_isModifiable, [],
    [nop,
        ret(fld(this, f_modifiable))]).

