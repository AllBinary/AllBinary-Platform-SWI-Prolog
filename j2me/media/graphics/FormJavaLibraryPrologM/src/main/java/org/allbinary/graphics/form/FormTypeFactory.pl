% Generated Code Do Not Modify

jclass('JcFormTypeFactory', 'JObject', [], [f_UNK = null, f_NULL_FORM_TYPE = null, f_TEMP_HORIZONTAL_FORM = null, f_HORIZONTAL_FORM = null, f_VERTICAL_CENTER_FORM = null], ['instance' = null], 'org.allbinary.graphics.form', class).

jmethod('JcFormTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcFormTypeFactory', 'instance'), new('JcFormTypeFactory', []))]).

jmethod('JcFormTypeFactory', s, jnew, [],
    [ret(alloc('JcFormTypeFactory', jinit_JcFormTypeFactory, [], false))]).

jmethod('JcFormTypeFactory', i, jinit_JcFormTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_UNK), "Unknown FormType"),
        set(fld(this, f_NULL_FORM_TYPE), new('JcFormType', [fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING)])),
        set(fld(this, f_TEMP_HORIZONTAL_FORM), new('JcFormType', ["TempHorizontal"])),
        set(fld(this, f_HORIZONTAL_FORM), new('JcFormType', ["Horizontal"])),
        set(fld(this, f_VERTICAL_CENTER_FORM), new('JcFormType', ["Vertical"]))]).

    
jmethod('JcFormTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFormTypeFactory', 'instance'))]).

    
jmethod('JcFormTypeFactory', i, jm_getFormType, [],
    [nop,
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_formType, null),
        if(send(l_displayInfo, jm_isPortrait, []), [
            set(l_formType, fld(this, f_VERTICAL_CENTER_FORM))], [
            set(l_formType, fld(this, f_HORIZONTAL_FORM))]),
        ret(l_formType)]).

