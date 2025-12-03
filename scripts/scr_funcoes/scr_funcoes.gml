#region globais

global.pontos = 0

global.destino = Menu;

global.transicao = true;


//funcao para mudar de room
function muda_room_transicao()
{
room_goto(global.destino)
}

function finaliza_transicao()
{
	global.transicao = false
}