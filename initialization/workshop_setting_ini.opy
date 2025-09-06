#!mainFile "../main.opy"

rule "工坊变量":
    @Event global
    tutorial_switch = createWorkshopSettingBool("制作器", "制作器教程提示", true)
