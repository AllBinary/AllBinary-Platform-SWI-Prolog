% Generated Code Do Not Modify

jclass('JcEmulatorCustomRenderer', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_renderStrings = null], [], 'org.allbinary.graphics.opengles.renderer', class).

jmethod('JcEmulatorCustomRenderer', s, jclinit, [],
    [nop]).

jmethod('JcEmulatorCustomRenderer', s, jnew, [],
    [ret(alloc('JcEmulatorCustomRenderer', jinit_JcEmulatorCustomRenderer, [], false))]).

jmethod('JcEmulatorCustomRenderer', i, jinit_JcEmulatorCustomRenderer, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_renderStrings), scall('JcRendererStrings', jm_getInstance, []))]).

    
jmethod('JcEmulatorCustomRenderer', i, jm_onSurfaceCreated, [l_gl, l_eglConfig],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_renderStrings), f_ON_SURFACE_CREATED)])),
        local(l_initEmulatorFactory, scall('JcInitEmulatorFactory', jm_getInstance, [])),
        if(not(send(l_initEmulatorFactory, jm_isInitEmulator, [])), [
            try([
                local(l_WAIT_FOR_EMULATOR, "Waiting on Emulator Initialization"),
                while(not(send(l_initEmulatorFactory, jm_isInitEmulator, [])), [
                    do(scall('JcPreLogUtil', jm_put, [l_WAIT_FOR_EMULATOR, this, fld(fld(this, f_renderStrings), f_ON_SURFACE_CREATED)])),
                    do(scall('JcThread', jm_sleep, [180]))])], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_renderStrings), f_ON_SURFACE_CREATED), l_e]))])], none)], [])]).

