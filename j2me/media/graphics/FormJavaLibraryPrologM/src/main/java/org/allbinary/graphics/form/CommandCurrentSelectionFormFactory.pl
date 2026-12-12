% Generated Code Do Not Modify

jclass('JcCommandCurrentSelectionFormFactory', 'JObject', [], [], [], 'org.allbinary.graphics.form', class).

jmethod('JcCommandCurrentSelectionFormFactory', s, jclinit, [],
    [nop]).

jmethod('JcCommandCurrentSelectionFormFactory', s, jnew, [],
    [ret(alloc('JcCommandCurrentSelectionFormFactory', jinit_JcCommandCurrentSelectionFormFactory, [], false))]).

jmethod('JcCommandCurrentSelectionFormFactory', i, jinit_JcCommandCurrentSelectionFormFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCommandCurrentSelectionFormFactory', s, jm_getInstance, [l_title, l_items, l_rectangle, l_formType, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcTouchFeatureFactory', jm_getInstance, []), f_TOUCH_ENABLED)]), [
            local(l_scrollSelectionForm, new('JcCommandCurrentSelectionForm', [l_title, l_items, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor])),
            do(send(l_scrollSelectionForm, jm_init, [l_rectangle, l_formType])),
            ret(l_scrollSelectionForm)], [
            ret(scall('JcScrollSelectionFormNoneFactory', jm_getInstance, []))])]).

