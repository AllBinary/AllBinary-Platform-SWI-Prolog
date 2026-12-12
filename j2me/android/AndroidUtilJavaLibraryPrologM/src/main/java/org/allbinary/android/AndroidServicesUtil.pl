% Generated Code Do Not Modify

jclass('JcAndroidServicesUtil', 'JObject', [], [f_logUtil = null, f_resourceUtil = null, f_SERVICE_LIMIT_MAX = 0, f_IS_SERVICE_RUNNING = null, f_SERVICE_NOT_FOUND_RUNNING = null], ['instance' = null], 'org.allbinary.android', class).

jmethod('JcAndroidServicesUtil', s, jclinit, [],
    [nop,
        set(sf('JcAndroidServicesUtil', 'instance'), new('JcAndroidServicesUtil', []))]).

jmethod('JcAndroidServicesUtil', s, jnew, [],
    [ret(alloc('JcAndroidServicesUtil', jinit_JcAndroidServicesUtil, [], false))]).

jmethod('JcAndroidServicesUtil', i, jinit_JcAndroidServicesUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_resourceUtil), scall('JcResourceUtil', jm_getInstance, [])),
        set(fld(this, f_SERVICE_LIMIT_MAX), 1000),
        set(fld(this, f_IS_SERVICE_RUNNING), "isServiceRunning"),
        set(fld(this, f_SERVICE_NOT_FOUND_RUNNING), "Service not found Running: ")]).

    
jmethod('JcAndroidServicesUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAndroidServicesUtil', 'instance'))]).

    
jmethod('JcAndroidServicesUtil', i, jm_isServiceRunning, [l_name],
    [nop,
        local(l_activityManager, send(send(fld(this, f_resourceUtil), jm_getContext, []), jm_getSystemService, [sf('JcContext', 'ACTIVITY_SERVICE')])),
        local(l_runningServicesList, send(l_activityManager, jm_getRunningServices, [fld(this, f_SERVICE_LIMIT_MAX)])),
        local(l_runningServiceInfo, null),
        local(l_serviceComponent, null),
        local(l_serviceName, null),
        local(l_size, send(l_runningServicesList, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_runningServiceInfo, send(l_runningServicesList, jm_get, [l_index])),
            set(l_serviceComponent, fld(l_runningServiceInfo, f_service)),
            set(l_serviceName, send(l_serviceComponent, jm_toString, [])),
            if(cmp(ge, send(l_serviceName, jm_indexOf, [l_name]), 0), [
                ret(true)], [])]),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_SERVICE_NOT_FOUND_RUNNING)), str(l_name)), this, fld(this, f_IS_SERVICE_RUNNING)])),
        ret(false)]).

