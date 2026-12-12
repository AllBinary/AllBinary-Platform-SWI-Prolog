% Generated Code Do Not Modify

jclass('JcComponentFactory', 'JObject', [], [f_VGA = null, f_IDE = null, f_SCSI = null, f_BRIDGE = null, f_ETHERNET = null, f_USB = null, f_MULTIMEDIA = null, f_PCI = null, f_RAID = null, f_SMBUS = null, f_PIC = null, f_Class = null, f_UNKNOWN = null], ['instance' = null], 'org.allbinary.logic.system.hardware.components', class).

jmethod('JcComponentFactory', s, jclinit, [],
    [nop,
        set(sf('JcComponentFactory', 'instance'), new('JcComponentFactory', []))]).

jmethod('JcComponentFactory', s, jnew, [],
    [ret(alloc('JcComponentFactory', jinit_JcComponentFactory, [], false))]).

jmethod('JcComponentFactory', i, jinit_JcComponentFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_VGA), new('JcComponent', ["VGA"])),
        set(fld(this, f_IDE), new('JcComponent', ["IDE"])),
        set(fld(this, f_SCSI), new('JcComponent', ["SCSI"])),
        set(fld(this, f_BRIDGE), new('JcComponent', ["bridge"])),
        set(fld(this, f_ETHERNET), new('JcComponent', ["Ethernet"])),
        set(fld(this, f_USB), new('JcComponent', ["USB"])),
        set(fld(this, f_MULTIMEDIA), new('JcComponent', ["Multimedia"])),
        set(fld(this, f_PCI), new('JcComponent', ["PCI"])),
        set(fld(this, f_RAID), new('JcComponent', ["RAID"])),
        set(fld(this, f_SMBUS), new('JcComponent', ["SMBus"])),
        set(fld(this, f_PIC), new('JcComponent', ["PIC"])),
        set(fld(this, f_Class), new('JcComponent', ["Class"])),
        set(fld(this, f_UNKNOWN), new('JcComponent', [fld(scall('JcCommonStrings', jm_getInstance, []), f_UNKNOWN)]))]).

    
jmethod('JcComponentFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcComponentFactory', 'instance'))]).

