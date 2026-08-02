//Herda o evento
event_inherited()

//Profundidade
depth = -1

//Me tornando alvo da camera
global.camera_target = id

//Direção
dir = 1

//Velocidade
spd_max = 2
spd_acc = 0.2
spd_boost = 0.8
spd_is_boosted = false

//Pulo
coyote_max = 0.15
coyote_time = coyote_max
jump_force = -4
jump_input = false

jump = function()
{
	//Pular
	vspd = jump_force
	//Reseta
	coyote_time = 0
	jump_input = false	
}