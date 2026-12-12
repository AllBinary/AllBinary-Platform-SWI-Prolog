% Generated Code Do Not Modify

jclass('JcDirectionalAnalogLocationInputProcessor', 'JcAnalogLocationInputProcessor', ['JcGameKeyEventSourceInterface'], [f_logUtil = null, f_inputProcessorArray = null, f_gameKeyFactory = null, f_leftGameKeyEvent = null, f_rightGameKeyEvent = null, f_upGameKeyEvent = null, f_downGameKeyEvent = null, f_leftTriggerGameKeyEvent = null, f_rightTriggerGameKeyEvent = null], [], 'org.allbinary.input', class).

jmethod('JcDirectionalAnalogLocationInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcAnalogLocationInputProcessor', jclinit, []))]).

    
jmethod('JcDirectionalAnalogLocationInputProcessor', s, jnew, [l_inputProcessorArray],
    [ret(alloc('JcDirectionalAnalogLocationInputProcessor', jinit_JcDirectionalAnalogLocationInputProcessor, [l_inputProcessorArray], false))]).

jmethod('JcDirectionalAnalogLocationInputProcessor', i, jinit_JcDirectionalAnalogLocationInputProcessor, [l_inputProcessorArray],
    [nop,
        do(nv(this, 'JcAnalogLocationInputProcessor', jinit_JcAnalogLocationInputProcessor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_gameKeyFactory), scall('JcGameKeyFactory', jm_getInstance, [])),
        set(fld(this, f_leftGameKeyEvent), sf('JcGameKeyEvent', 'NONE')),
        set(fld(this, f_rightGameKeyEvent), sf('JcGameKeyEvent', 'NONE')),
        set(fld(this, f_upGameKeyEvent), sf('JcGameKeyEvent', 'NONE')),
        set(fld(this, f_downGameKeyEvent), sf('JcGameKeyEvent', 'NONE')),
        set(fld(this, f_leftTriggerGameKeyEvent), sf('JcGameKeyEvent', 'NONE')),
        set(fld(this, f_rightTriggerGameKeyEvent), sf('JcGameKeyEvent', 'NONE')),
        set(fld(this, f_inputProcessorArray), l_inputProcessorArray),
        try([
            set(fld(this, f_leftGameKeyEvent), send(scall('JcGameKeyEventFactory', jm_getInstance, []), jm_getInstanceForInput, [this, fld(fld(this, f_gameKeyFactory), f_LEFT)])),
            set(fld(this, f_rightGameKeyEvent), send(scall('JcGameKeyEventFactory', jm_getInstance, []), jm_getInstanceForInput, [this, fld(fld(this, f_gameKeyFactory), f_RIGHT)])),
            set(fld(this, f_upGameKeyEvent), send(scall('JcGameKeyEventFactory', jm_getInstance, []), jm_getInstanceForInput, [this, fld(fld(this, f_gameKeyFactory), f_UP)])),
            set(fld(this, f_downGameKeyEvent), send(scall('JcGameKeyEventFactory', jm_getInstance, []), jm_getInstanceForInput, [this, fld(fld(this, f_gameKeyFactory), f_DOWN)])),
            set(fld(this, f_leftTriggerGameKeyEvent), send(scall('JcGameKeyEventFactory', jm_getInstance, []), jm_getInstanceForInput, [this, fld(fld(this, f_gameKeyFactory), f_KEY_NUM0)])),
            set(fld(this, f_rightTriggerGameKeyEvent), send(scall('JcGameKeyEventFactory', jm_getInstance, []), jm_getInstanceForInput, [this, fld(fld(this, f_gameKeyFactory), f_KEY_NUM5)]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR), l_e]))])], none)]).

    
jmethod('JcDirectionalAnalogLocationInputProcessor', i, jm_process, [l_allbinaryLayerManager, l_analogLocationInput],
    [nop,
        if(any([and(ne(l_allbinaryLayerManager, null), not(inst(l_allbinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_analogLocationInput, null), not(inst(l_analogLocationInput, 'JcAnalogLocationInput')))]), [ret(sup(this, 'JcAnalogLocationInputProcessor', jm_process, [l_allbinaryLayerManager, l_analogLocationInput]))], []),
        try([
            local(l_customGPoint, null),
            set(l_customGPoint, send(l_analogLocationInput, jm_getCustomGPoint, [])),
            local(l_x, send(l_customGPoint, jm_getX, [])),
            local(l_y, send(l_customGPoint, jm_getY, [])),
            local(l_leftTrigger, send(l_analogLocationInput, jm_getLeftTrigger, [])),
            local(l_rightTrigger, send(l_analogLocationInput, jm_getRightTrigger, [])),
            if(cmp(lt, l_x, 0), [
                do(send(idx(fld(this, f_inputProcessorArray), send(fld(this, f_leftGameKeyEvent), jm_getKey, [])), jm_processAnalog, [l_allbinaryLayerManager, fld(this, f_leftGameKeyEvent), l_x]))], [
                if(cmp(gt, l_x, 0), [
                do(send(idx(fld(this, f_inputProcessorArray), send(fld(this, f_rightGameKeyEvent), jm_getKey, [])), jm_processAnalog, [l_allbinaryLayerManager, fld(this, f_rightGameKeyEvent), l_x]))], [])]),
            if(cmp(lt, l_y, 0), [
                do(send(idx(fld(this, f_inputProcessorArray), send(fld(this, f_downGameKeyEvent), jm_getKey, [])), jm_processAnalog, [l_allbinaryLayerManager, fld(this, f_downGameKeyEvent), l_y]))], [
                if(cmp(gt, l_y, 0), [
                do(send(idx(fld(this, f_inputProcessorArray), send(fld(this, f_upGameKeyEvent), jm_getKey, [])), jm_processAnalog, [l_allbinaryLayerManager, fld(this, f_upGameKeyEvent), l_y]))], [])]),
            if(cmp(gt, l_leftTrigger, 0), [
                do(send(idx(fld(this, f_inputProcessorArray), send(fld(this, f_leftTriggerGameKeyEvent), jm_getKey, [])), jm_processAnalog, [l_allbinaryLayerManager, fld(this, f_leftTriggerGameKeyEvent), l_leftTrigger]))], []),
            if(cmp(gt, l_rightTrigger, 0), [
                do(send(idx(fld(this, f_inputProcessorArray), send(fld(this, f_rightTriggerGameKeyEvent), jm_getKey, [])), jm_processAnalog, [l_allbinaryLayerManager, fld(this, f_rightTriggerGameKeyEvent), l_rightTrigger]))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, ["Unable to process analog input", this, fld(l_commonStrings, f_PROCESS), l_e]))])], none)]).

    
jmethod('JcDirectionalAnalogLocationInputProcessor', i, jm_getSourceId, [],
    [nop,
        ret(0)]).

