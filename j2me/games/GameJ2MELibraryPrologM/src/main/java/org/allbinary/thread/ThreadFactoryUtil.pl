% Generated Code Do Not Modify

jclass('JcThreadFactoryUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.thread', class).

jmethod('JcThreadFactoryUtil', s, jclinit, [],
    [nop,
        set(sf('JcThreadFactoryUtil', 'instance'), new('JcThreadFactoryUtil', []))]).

jmethod('JcThreadFactoryUtil', s, jnew, [],
    [ret(alloc('JcThreadFactoryUtil', jinit_JcThreadFactoryUtil, [], false))]).

jmethod('JcThreadFactoryUtil', i, jinit_JcThreadFactoryUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcThreadFactoryUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcThreadFactoryUtil', 'instance'))]).

    
jmethod('JcThreadFactoryUtil', i, jm_getInstanceGameCanvasRunnable, [l_runnable],
    [nop,
        ret(send(this, jm_getInstanceType, [l_runnable, send(l_runnable, jm_getType, [])]))]).

    
jmethod('JcThreadFactoryUtil', i, jm_getInstanceForRunnable, [l_runnable],
    [nop,
        ret(send(this, jm_getInstanceType, [l_runnable, send(l_runnable, jm_getType, [])]))]).

    
jmethod('JcThreadFactoryUtil', i, jm_getInstanceType, [l_runnable, l_type],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        if(scall('JcJ2MEUtil', jm_isHTML, []), [
            if(or(eq(l_type, sf('JcDemoCanvas', 'TYPE')), eq(l_type, sf('JcAllBinaryGameCanvas', 'TYPE'))), [
                local(l_demoGameSingleThreadStartRunnable, new('JcRunnableCanvasSingleThreadStartRunnable', [l_runnable])),
                do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, ["Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_runnable])]), jm_toString, []), this, fld(l_commonStrings, f_CONSTRUCTOR)])),
                local(l_primaryThreadPool, scall('JcPrimaryThreadPool', jm_getInstance, [])),
                do(send(l_primaryThreadPool, jm_runTask, [l_demoGameSingleThreadStartRunnable]))], [
                do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, ["Using Pseudo Thread for Runnable under PlayN/HTML5: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_runnable])]), jm_toString, []), this, fld(l_commonStrings, f_CONSTRUCTOR)])),
                local(l_primaryThreadPool, scall('JcPrimaryThreadPool', jm_getInstance, [])),
                do(send(l_primaryThreadPool, jm_runTask, [l_runnable]))])], []),
        local(l_thread, new('JcThread', [l_runnable, send(l_runnable, jm_toString, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_thread, jm_toString, []), this, fld(l_commonStrings, f_CONSTRUCTOR)])),
        ret(l_thread)]).

    
jmethod('JcThreadFactoryUtil', i, jm_start, [l_thread],
    [nop,
        do(send(l_thread, jm_start, []))]).

