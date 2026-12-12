% Generated Code Do Not Modify

jclass('JcAndroidTitleProgressBar', 'JcProgressCanvas', [], [f_showTitleProgressBarRunnable = null, f_dismissTitleProgressBarRunnable = null, f_progressDialogPortionSetProgressRunnable = null, f_progressDialogSetProgressRunnable = null, f_progressActivity = null, f_portion = 0], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jclass('JcAndroidTitleProgressBar_TitleProgressBarSetProgressRunnable', 'JObject', ['JcRunnable'], [f_androidTitleProgressBar = null], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcAndroidTitleProgressBar_TitleProgressBarSetProgressRunnable', s, jclinit, [],
    [nop]).

        
jmethod('JcAndroidTitleProgressBar_TitleProgressBarSetProgressRunnable', s, jnew, [l_androidTitleProgressBar],
    [ret(alloc('JcAndroidTitleProgressBar_TitleProgressBarSetProgressRunnable', jinit_JcAndroidTitleProgressBar_TitleProgressBarSetProgressRunnable, [l_androidTitleProgressBar], true))]).

jmethod('JcAndroidTitleProgressBar_TitleProgressBarSetProgressRunnable', i, jinit_JcAndroidTitleProgressBar_TitleProgressBarSetProgressRunnable, [l_androidTitleProgressBar],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
            set(fld(this, f_androidTitleProgressBar), l_androidTitleProgressBar)]).

        
jmethod('JcAndroidTitleProgressBar_TitleProgressBarSetProgressRunnable', i, jm_run, [],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            try([
                local(l_value, conv(i, send(fld(this, f_androidTitleProgressBar), jm_getValue, []))),
                do(send(fld(fld(this, f_androidTitleProgressBar), f_progressActivity), jm_onTitleProgressBarSetProgress, [l_value]))], [c(['JcException'], l_e, [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

jclass('JcAndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable', 'JObject', ['JcRunnable'], [f_androidTitleProgressBar = null], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcAndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable', s, jclinit, [],
    [nop]).

        
jmethod('JcAndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable', s, jnew, [l_androidTitleProgressBar],
    [ret(alloc('JcAndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable', jinit_JcAndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable, [l_androidTitleProgressBar], true))]).

jmethod('JcAndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable', i, jinit_JcAndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable, [l_androidTitleProgressBar],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
            set(fld(this, f_androidTitleProgressBar), l_androidTitleProgressBar)]).

        
jmethod('JcAndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable', i, jm_run, [],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            try([
                local(l_value, conv(i, bin(d, add, send(fld(this, f_androidTitleProgressBar), jm_getValue, []), bin(d, div, send(fld(this, f_androidTitleProgressBar), jm_getMaxValue, []), fld(fld(this, f_androidTitleProgressBar), f_portion))))),
                do(send(fld(fld(this, f_androidTitleProgressBar), f_progressActivity), jm_onTitleProgressBarSetProgress, [l_value]))], [c(['JcException'], l_e, [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

jclass('JcAndroidTitleProgressBar_ShowTitleProgressBarRunnable', 'JObject', ['JcRunnable'], [f_androidTitleProgressBar = null], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcAndroidTitleProgressBar_ShowTitleProgressBarRunnable', s, jclinit, [],
    [nop]).

        
jmethod('JcAndroidTitleProgressBar_ShowTitleProgressBarRunnable', s, jnew, [l_androidTitleProgressBar],
    [ret(alloc('JcAndroidTitleProgressBar_ShowTitleProgressBarRunnable', jinit_JcAndroidTitleProgressBar_ShowTitleProgressBarRunnable, [l_androidTitleProgressBar], true))]).

jmethod('JcAndroidTitleProgressBar_ShowTitleProgressBarRunnable', i, jinit_JcAndroidTitleProgressBar_ShowTitleProgressBarRunnable, [l_androidTitleProgressBar],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
            set(fld(this, f_androidTitleProgressBar), l_androidTitleProgressBar)]).

        
jmethod('JcAndroidTitleProgressBar_ShowTitleProgressBarRunnable', i, jm_run, [],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            try([
                local(l_maxValue, conv(i, send(fld(this, f_androidTitleProgressBar), jm_getMaxValue, []))),
                do(send(fld(fld(this, f_androidTitleProgressBar), f_progressActivity), jm_onShowTitleProgressBar, [l_maxValue, false]))], [c(['JcException'], l_e, [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

jclass('JcAndroidTitleProgressBar_DismissTitleProgressBarRunnable', 'JObject', ['JcRunnable'], [f_androidTitleProgressBar = null], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcAndroidTitleProgressBar_DismissTitleProgressBarRunnable', s, jclinit, [],
    [nop]).

        
jmethod('JcAndroidTitleProgressBar_DismissTitleProgressBarRunnable', s, jnew, [l_androidTitleProgressBar],
    [ret(alloc('JcAndroidTitleProgressBar_DismissTitleProgressBarRunnable', jinit_JcAndroidTitleProgressBar_DismissTitleProgressBarRunnable, [l_androidTitleProgressBar], true))]).

jmethod('JcAndroidTitleProgressBar_DismissTitleProgressBarRunnable', i, jinit_JcAndroidTitleProgressBar_DismissTitleProgressBarRunnable, [l_androidTitleProgressBar],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
            set(fld(this, f_androidTitleProgressBar), l_androidTitleProgressBar)]).

        
jmethod('JcAndroidTitleProgressBar_DismissTitleProgressBarRunnable', i, jm_run, [],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            try([
                do(send(fld(fld(this, f_androidTitleProgressBar), f_progressActivity), jm_onDismissTitleProgressBar, []))], [c(['JcException'], l_e, [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

jmethod('JcAndroidTitleProgressBar', s, jclinit, [],
    [nop,
        do(scall('JcProgressCanvas', jclinit, []))]).

    
jmethod('JcAndroidTitleProgressBar', s, jnew, [l_title, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcAndroidTitleProgressBar', jinit_JcAndroidTitleProgressBar, [l_title, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcAndroidTitleProgressBar', i, jinit_JcAndroidTitleProgressBar, [l_title, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcProgressCanvas', jinit_JcProgressCanvas, [l_title, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_showTitleProgressBarRunnable), newouter(this, 'JcAndroidTitleProgressBar_ShowTitleProgressBarRunnable', [this])),
        set(fld(this, f_dismissTitleProgressBarRunnable), newouter(this, 'JcAndroidTitleProgressBar_DismissTitleProgressBarRunnable', [this])),
        set(fld(this, f_progressDialogPortionSetProgressRunnable), newouter(this, 'JcAndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable', [this])),
        set(fld(this, f_progressDialogSetProgressRunnable), newouter(this, 'JcAndroidTitleProgressBar_TitleProgressBarSetProgressRunnable', [this])),
        set(fld(this, f_progressActivity), sf('JcNullProgressActivity', 'NULL_PROGRESS_ACTIVITY')),
        set(fld(this, f_portion), 0)]).

    
jmethod('JcAndroidTitleProgressBar', i, jm_init, [l_activity],
    [nop,
        set(fld(this, f_progressActivity), l_activity)]).

    
jmethod('JcAndroidTitleProgressBar', i, jm_isInitialized, [],
    [nop,
        if(ne(fld(this, f_progressActivity), sf('JcNullProgressActivity', 'NULL_PROGRESS_ACTIVITY')), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcAndroidTitleProgressBar', i, jm_start, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_START_METHOD_NAME)])),
            do(sup(this, 'JcProgressCanvas', jm_start, [])),
            do(send(fld(this, f_progressActivity), jm_runOnUiThread, [fld(this, f_showTitleProgressBarRunnable)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_START_METHOD_NAME), l_e]))])], none)]).

    
jmethod('JcAndroidTitleProgressBar', i, jm_end, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_END_METHOD_NAME)])),
            do(send(fld(this, f_progressActivity), jm_runOnUiThread, [fld(this, f_dismissTitleProgressBarRunnable)])),
            do(sup(this, 'JcProgressCanvas', jm_end, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_END_METHOD_NAME), l_e]))])], none)]).

    
jmethod('JcAndroidTitleProgressBar', i, jm_addPortion, [l_value, l_text, l_index],
    [nop,
        try([
            do(sup(this, 'JcProgressCanvas', jm_addPortion, [l_value, l_text, l_index])),
            set(fld(this, f_portion), l_value),
            do(send(fld(this, f_progressActivity), jm_runOnUiThread, [fld(this, f_progressDialogPortionSetProgressRunnable)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_ADD_PORTION), l_e]))])], none)]).

    
jmethod('JcAndroidTitleProgressBar', i, jm_addNormalPortion, [l_value, l_text],
    [nop,
        try([
            do(sup(this, 'JcProgressCanvas', jm_addNormalPortion, [l_value, l_text])),
            set(fld(this, f_portion), l_value),
            do(send(fld(this, f_progressActivity), jm_runOnUiThread, [fld(this, f_progressDialogPortionSetProgressRunnable)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_ADD_PORTION), l_e]))])], none)]).

    
jmethod('JcAndroidTitleProgressBar', i, jm_setValue, [l_value],
    [nop,
        try([
            do(sup(this, 'JcProgressCanvas', jm_setValue, [l_value])),
            do(send(fld(this, f_progressActivity), jm_runOnUiThread, [fld(this, f_progressDialogSetProgressRunnable)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setValue", l_e]))])], none)]).

    
jmethod('JcAndroidTitleProgressBar', i, jm_waitUntilDisplayed, [],
    [nop]).

    
jmethod('JcAndroidTitleProgressBar', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcProgressCanvas', jm_paint, [l_graphics]))], [])]).

