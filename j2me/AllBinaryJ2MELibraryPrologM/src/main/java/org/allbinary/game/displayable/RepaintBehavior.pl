% Generated Code Do Not Modify

jclass('JcRepaintBehavior', 'JObject', [], [f_logUtil = null, f_NAME = null], ['instance' = null], 'org.allbinary.game.displayable', class).

jmethod('JcRepaintBehavior', s, jclinit, [],
    [nop,
        set(sf('JcRepaintBehavior', 'instance'), new('JcRepaintBehavior', []))]).

jmethod('JcRepaintBehavior', s, jnew, [],
    [ret(alloc('JcRepaintBehavior', jinit_JcRepaintBehavior, [], false))]).

jmethod('JcRepaintBehavior', i, jinit_JcRepaintBehavior, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_NAME), "RepaintBehavior")]).

    
jmethod('JcRepaintBehavior', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRepaintBehavior', 'instance'))]).

    
jmethod('JcRepaintBehavior', i, jm_repaint, [l_canvas],
    [nop]).

    
jmethod('JcRepaintBehavior', i, jm_onChangeRepaint, [l_canvas],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        if(send(l_features, jm_isFeature, [fld(l_openGLFeatureFactory, f_OPENGL)]), [
            do(send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_process, []))], [
            local(l_thread, new('JcThread', [new('JcRepaintRunnable', [l_canvas]), fld(this, f_NAME)])),
            do(send(l_thread, jm_start, []))])]).

