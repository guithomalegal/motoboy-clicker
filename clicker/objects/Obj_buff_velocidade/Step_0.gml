/// @description Insert description here
// You can write your code in this editor

#region switch dele
switch (estado) {
case estados_buff.DESATIVADO:

	if global.custovel <= global.dinheiro {
		estado = estados_buff.ATIVO
	}

break

case estados_buff.ATIVO:

	if global.custovel > global.dinheiro {
		estado = estados_buff.DESATIVADO
	}
	
	if _pressionado {
		estado = estados_buff.BONUS
	}
	

break

case estados_buff.BONUS:
	
	global.tempo_corrida -= 0.2
	global.dinheiro -= custo
	global.custovel *= 1.5	
	
	estado = estados_buff.DESATIVADO

break

}
#endregion