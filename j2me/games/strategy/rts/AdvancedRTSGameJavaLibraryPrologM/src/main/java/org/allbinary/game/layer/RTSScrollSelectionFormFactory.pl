% Generated Code Do Not Modify

jclass('JcRTSScrollSelectionFormFactory', 'JObject', [], [], [], 'org.allbinary.game.layer', class).

jmethod('JcRTSScrollSelectionFormFactory', s, jclinit, [],
    [nop]).

jmethod('JcRTSScrollSelectionFormFactory', s, jnew, [],
    [ret(alloc('JcRTSScrollSelectionFormFactory', jinit_JcRTSScrollSelectionFormFactory, [], false))]).

jmethod('JcRTSScrollSelectionFormFactory', i, jinit_JcRTSScrollSelectionFormFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRTSScrollSelectionFormFactory', s, jm_getInstance, [l_formLabel, l_items],
    [nop,
        local(l_basicColorFactory, scall('JcBasicColorFactory', jm_getInstance, [])),
        local(l_touchButtonLocationHelper, new('JcTouchButtonLocationHelper', [])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_menuX, bin(i, add, fld(scall('JcCommonButtons', jm_getInstance, []), f_STANDARD_BUTTON_SIZE), send(l_touchButtonLocationHelper, jm_getColumnsRemainderHalf, []))),
        local(l_width, bin(i, sub, send(l_displayInfo, jm_getLastWidth, []), bin(i, mul, l_menuX, 2))),
        local(l_menuRectangle, new('JcRectangle', [send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [l_menuX, 16]), l_width, fld(scall('JcCommonButtons', jm_getInstance, []), f_STANDARD_BUTTON_SIZE)])),
        ret(scall('JcMultipleScrollSelectionHorizontalForm', jm_createForm, [l_formLabel, l_items, l_menuRectangle, fld(scall('JcFormTypeFactory', jm_getInstance, []), f_HORIZONTAL_FORM), 0, fld(l_basicColorFactory, f_BLACK), fld(l_basicColorFactory, f_WHITE)]))]).

