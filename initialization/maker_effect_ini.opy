#!mainFile "../main.opy"

rule "制作器效果参数初始化":
    @Event eachPlayer
    @Condition eventPlayer.maker_mode == true

    eventPlayer.ue_records = []
    eventPlayer.checkpoint_i = 0
    eventPlayer.checkpoint_name = null
    eventPlayer.checkpoint_location = vect(0, 0, 0)
    eventPlayer.checkpoint_location_list = []
    eventPlayer.cursor_color = Color.GREEN
    eventPlayer.set_checkpoint_state = true