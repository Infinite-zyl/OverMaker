# 加载游戏设置
#!include "settings/settings.opy"

# 加载变量信息 TODO
#!include "parameter/"

# 加载公共方法
#!include "common/"

# 参数初始化
#!include "initialization/"

# 加载制作器基础项目
#!include "base/"


macro Plyaer.init():
    eventPlayer.setMoveSpeed(0)
    eventPlayer.disallowBtn()
    

macro Plyaer.clear():
    eventPlayer.allowBtn()
    eventPlayer.setMoveSpeed(100)
    eventPlayer.removeAllUE()
    
rule "禁用查看器":
    disableInspector()

rule "地图编辑模式":
    @Event eachPlayer
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    
    
    if eventPlayer.maker_mode == false:
        eventPlayer.maker_mode = true
        eventPlayer.init()
        smallMessage(eventPlayer, "进入地图编辑模式")
    else:
        smallMessage(eventPlayer, "退出地图编辑模式")
        eventPlayer.clear()
        eventPlayer.maker_mode = false