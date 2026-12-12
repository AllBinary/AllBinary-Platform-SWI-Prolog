% Generated Code Do Not Modify

jclass('JcImageActionScriptOutputProcessor', 'JObject', [], [f_logUtil = null], [], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', class).

jmethod('JcImageActionScriptOutputProcessor', s, jclinit, [],
    [nop]).

    
jmethod('JcImageActionScriptOutputProcessor', s, jnew, [],
    [ret(alloc('JcImageActionScriptOutputProcessor', jinit_JcImageActionScriptOutputProcessor, [], false))]).

jmethod('JcImageActionScriptOutputProcessor', i, jinit_JcImageActionScriptOutputProcessor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcImageActionScriptOutputProcessor', s, jm_process, [l_imageActionScriptOutputInterface, l_frame],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, [cat(str("Start - Processing at: "), str(send(l_imageActionScriptOutputInterface, jm_toString, []))), "ImageActionScriptOutputProcessor", fld(l_commonStrings, f_PROCESS)])),
        local(l_imageTypes, send(l_imageActionScriptOutputInterface, jm_getImageTypes, [])),
        local(l_vector, send(l_imageTypes, jm_getVector, [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_imageType, send(l_vector, jm_get, [l_index])),
            local(l_imageIOInterface, scall('JcInputImageIOInterfaceFactory', jm_getInstance, [l_imageType])),
            do(send(l_imageIOInterface, jm_save, [l_frame]))])]).

