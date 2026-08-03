if(activate)
{
	if(!first_state_is_defined)	{state = states.INTIAL;first_state_is_defined = true;}
	
	if(state == states.INTIAL)
	{
		//Comecei a aparecer agora
		sprite_index = spr_lancer_smoke
		
		if(image_index >= image_number -1)
		{
			//Ativando o proximo canhao
			if(global.lancers[|global.lancer_index + 1] != undefined)
			{
				global.lancer_index++
			
				with(global.lancers[|global.lancer_index])
				{
					activate = true
				}
			}
			
			//Vou pro proximo estado
			state = states.NORMAL
		}
	}
	
	else if(state == states.NORMAL)
	{
		sprite_index = spr_lancer	
	}
}

else 
{
	//Reseta
	if(state == states.NORMAL)
	{
		first_state_is_defined = false
		state = states.INTIAL	
	}
	
	else if(state == states.INTIAL)
	{
		sprite_index = spr_lancer_smoke
		
		if(image_index >= image_number -1)
		{
			//Vou pro estado NULL
			state = NULL
		}
	}
}
