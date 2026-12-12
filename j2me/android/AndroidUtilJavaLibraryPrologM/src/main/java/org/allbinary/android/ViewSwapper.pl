% Generated Code Do Not Modify

jclass('JcViewSwapper', 'JObject', [], [f_rootViewId = 0, f_activity = null, f_currentMainViewId = 0, f_mainViewArray = null, f_topViewArray = null], ['NULL_VIEW_ARRAY' = null], 'org.allbinary.android', class).

jmethod('JcViewSwapper', s, jclinit, [],
    [nop,
        set(sf('JcViewSwapper', 'NULL_VIEW_ARRAY'), newarr([0], null))]).

    
jmethod('JcViewSwapper', s, jnew, [l_activity, l_rootViewId],
    [ret(alloc('JcViewSwapper', jinit_JcViewSwapper, [l_activity, l_rootViewId], false))]).

jmethod('JcViewSwapper', i, jinit_JcViewSwapper, [l_activity, l_rootViewId],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_currentMainViewId), neg(i, 1)),
        set(fld(this, f_mainViewArray), sf('JcViewSwapper', 'NULL_VIEW_ARRAY')),
        set(fld(this, f_topViewArray), sf('JcViewSwapper', 'NULL_VIEW_ARRAY')),
        set(fld(this, f_activity), l_activity),
        set(fld(this, f_rootViewId), l_rootViewId)]).

    
jmethod('JcViewSwapper', i, jm_setMainViews, [l_viewArray],
    [nop,
        set(fld(this, f_mainViewArray), l_viewArray)]).

    
jmethod('JcViewSwapper', i, jm_setTopViewArray, [l_topViewArray],
    [nop,
        set(fld(this, f_topViewArray), l_topViewArray)]).

    
jmethod('JcViewSwapper', i, jm_setMainView, [l_id],
    [nop,
        local(l_viewGroup, send(fld(this, f_activity), jm_findViewById, [fld(this, f_rootViewId)])),
        if(ne(l_id, fld(this, f_currentMainViewId)), [
            for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_topViewArray))), [do(pre(l_index, i, 1))], [
                do(send(l_viewGroup, jm_removeView, [idx(fld(this, f_topViewArray), l_index)]))]),
            for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_mainViewArray))), [do(pre(l_index, i, 1))], [
                if(ne(l_id, send(idx(fld(this, f_mainViewArray), l_index), jm_getId, [])), [
                    do(send(l_viewGroup, jm_removeView, [idx(fld(this, f_mainViewArray), l_index)]))], [])]),
            for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_mainViewArray))), [do(pre(l_index, i, 1))], [
                if(eq(l_id, send(idx(fld(this, f_mainViewArray), l_index), jm_getId, [])), [
                    do(send(l_viewGroup, jm_addView, [idx(fld(this, f_mainViewArray), l_index)])),
                    set(fld(this, f_currentMainViewId), l_id)], [])]),
            for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_topViewArray))), [do(pre(l_index, i, 1))], [
                do(send(l_viewGroup, jm_addView, [idx(fld(this, f_topViewArray), l_index)]))])], [])]).

