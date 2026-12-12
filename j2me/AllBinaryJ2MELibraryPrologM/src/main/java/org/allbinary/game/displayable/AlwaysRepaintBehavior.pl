% Generated Code Do Not Modify

jclass('JcAlwaysRepaintBehavior', 'JcRepaintBehavior', [], [f_NAME_AlwaysRepaintBehavior = null], ['instanceC' = null], 'org.allbinary.game.displayable', class).

jmethod('JcAlwaysRepaintBehavior', s, jclinit, [],
    [nop,
        do(scall('JcRepaintBehavior', jclinit, [])),
        set(sf('JcAlwaysRepaintBehavior', 'instanceC'), new('JcAlwaysRepaintBehavior', []))]).

jmethod('JcAlwaysRepaintBehavior', s, jnew, [],
    [ret(alloc('JcAlwaysRepaintBehavior', jinit_JcAlwaysRepaintBehavior, [], false))]).

jmethod('JcAlwaysRepaintBehavior', i, jinit_JcAlwaysRepaintBehavior, [],
    [do(nv(this, 'JcRepaintBehavior', jinit_JcRepaintBehavior, [])),
        set(fld(this, f_NAME_AlwaysRepaintBehavior), "AlwaysRepaintBehavior")]).

    
jmethod('JcAlwaysRepaintBehavior', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAlwaysRepaintBehavior', 'instanceC'))]).

    
jmethod('JcAlwaysRepaintBehavior', i, jm_repaint, [l_canvas],
    [nop,
        if(any([and(ne(l_canvas, null), not(inst(l_canvas, 'JcCanvas')))]), [ret(sup(this, 'JcRepaintBehavior', jm_repaint, [l_canvas]))], []),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        if(send(l_features, jm_isFeature, [fld(l_openGLFeatureFactory, f_OPENGL)]), [
            do(send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_process, []))], [
            local(l_thread, new('JcThread', [new('JcRepaintRunnable', [l_canvas]), fld(this, f_NAME_AlwaysRepaintBehavior)])),
            do(send(l_thread, jm_start, []))])]).

    
jmethod('JcAlwaysRepaintBehavior', i, jm_onChangeRepaint, [l_canvas],
    [nop,
        if(any([and(ne(l_canvas, null), not(inst(l_canvas, 'JcCanvas')))]), [ret(sup(this, 'JcRepaintBehavior', jm_onChangeRepaint, [l_canvas]))], [])]).

