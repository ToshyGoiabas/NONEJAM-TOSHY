//Atualizando os segundos
global.second = delta_time / 1000000

//Usando o método de tempo
make_motion()

if(global.camera_target.object_index == obj_lancer)
{
	//Seguir o canhao
	global.camera_target = global.lancers[|global.lancer_index]
	
	if(global.lancer_index >= ds_list_size(global.lancers) - 1)
	{
		//Trocar
		lancer_target_timer-=global.second
		
		if(lancer_target_timer <= 0) global.camera_target = obj_player
	}
}

else
{
	lancer_target_timer = 1	
}

//Debug de restart
if(keyboard_check_pressed(ord("R"))) {ds_list_clear(global.lancers);room_restart();}