//Eu so vou rodar meu codigo se eu tiver um alvo
if(!alvo)exit;
   

//Alternando o alpha com base na velocidade
image_alpha = speed / 5;
    
//Isso so roda se eu tenho alvo

//Eu vou me esticar com base na minha velocidade
image_xscale = lerp(image_xscale, speed * 3, 0.1)
image_angle = direction

if(voltar == false)
{
    //Se eu ainda nao estou voltando, eu diminuo a minha velocidade
    //Preciso perder velocidade
    speed -= 0.1; 
    
    if(speed <= 0)
    {
        voltar = true
        
        //Definindo a direçao aqui porque esse codigo so roda uma vez
        //so vou rodar isso depois de ter perdido toda a minha velocidade
        //Deixando a direçao meia aleatoria
        var _x = alvo.x + random_range(-5, 5);
        var _y = alvo.y + random_range(-4, 0);
        var _dir = point_direction(x, y, _x, _y);
        direction = _dir;
    }
}
else 
{
	 //Se eu ja estou voltando, eu nao preciso diminuir a minha velocidade mas preciso ir na direçao do jgoador
    //E agr eu preciso ganhar velocidade
    speed += 0.2;
    
    var _player = instance_place(x, y, obj_player)
    //se eu colidi com o player, eu me destruo
    if(_player)
    {    
        //Fazendo o efeito mola com o player
        with(_player)
        {
            var _xscale = random_range(0.3, 0.3)
            var _yscale = random_range(-0.3, 0.3)
            efeito_squash(1 + _xscale, 1 + _yscale)
            
            //fazendo o efeito de brilho
            var _intensidade = random_range(0.3, 1)
            aplica_efeito_brilho(#FFB84A, _intensidade)
            
        }
        
        //Dando um screenshake
        screenshake(3)
        //eu me destruo
        instance_destroy(id)
    }
   
}


   






