//Pega input
var _right_check = max(keyboard_check(ord("D")),keyboard_check(vk_right))
var _left_check = max(keyboard_check(ord("A")),keyboard_check(vk_left))
var _right_pressed = max(keyboard_check_pressed(ord("D")),keyboard_check_pressed(vk_right))
var _left_pressed = max(keyboard_check_pressed(ord("A")),keyboard_check_pressed(vk_left))

if(_right_check || _left_check)
{
	//Resetando a velocidade na troca de teclas
	if((_right_pressed && !_right_check) || (_left_pressed && ! _left_check)) {spd = 0; spd_is_boosted = false;}
	
	//Adicionando um boost de velocidade
	if(!spd_is_boosted)
	{
		spd = spd_boost
		spd_is_boosted = true
	}
	
	//Vou me mover
	spd+=spd_acc
	
	//Limitando a velocidade
	if(spd >= spd_max) spd = spd_max
	
	//Definindo a direção
	if(_right_check && !_left_check) dir = 1
	
	else if(_left_check && !_right_check) dir = -1	
	
	else spd = 0
}

else
{
	//Não vou me mover
	spd = 0
	
	//Reseta o boost
	spd_is_boosted = false
}

//Mudando a direção do meu olhar
if(spd >= spd_max / 2) image_xscale = dir

//Aplicando velocidade
hspd = spd * dir

//Pulo
//Pega input
var _space_pressed = keyboard_check_pressed(vk_space)

if(place_meeting(x,y+2,obj_solid))
{
	//Ativa o coyote time
	coyote_time = coyote_max
	
	if(_space_pressed)
	{
		jump_input = true
	}
	
	if(jump_input)
	{
		jump()
	}
}

else
{
	if(_space_pressed && place_meeting(x,y+15,obj_solid) )
	{
		jump_input = true
	}
	
	else if(_space_pressed && !place_meeting(x,y+15,obj_solid))
	{
		if(coyote_time > 0) jump()	
	}
	
	coyote_time-=global.second	
}

//Vendo se ativei coisas
var _inter = instance_place(x,y,obj_interactive_parent)

if(_inter)
{
	//Ativar
	if(_inter.key == NULL)
	{
		//ativa direto
		if(_inter.activate == false)
		{
			with(_inter)
			{
				action()	
			}
			
			_inter.activate = true
		}
	}
	
	else
	{
		//ativa com a tecla
		if(_inter.key && _inter.activate == false)
		{
			with(_inter)
			{
				action()	
			}
			
			_inter.activate = true
		}
	}
}

//Herda o evento
event_inherited()

