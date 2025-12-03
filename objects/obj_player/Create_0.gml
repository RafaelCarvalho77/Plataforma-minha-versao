//iniciando coisas
inicia_efeito_squash()
inicia_efeito_brilho()

//Inicia musica de backgroud
//audio_stop_all()
if(!audio_is_playing(snd_fundo))
{
    audio_play_sound(snd_fundo, 0, 1)
}



#region variaveis
//variaveis de movimento
velh     = 0;
max_velh = 1;
velv     = 0;
max_velv = 4;
grav     = 0.2;
max_velh_sprint = 2

//Pulo duplo
qtd_pulos = 2
qtd_pulos_atual = qtd_pulos

//Variaveis do coyote jump
coyote_timer = game_get_speed(gamespeed_fps) * 0.1;
coyote_timer_atual = coyote_timer


//Variaveis do buffer do pulo
pulo_timer = game_get_speed(gamespeed_fps) * 0.1;
pulo_timer_atual = 0


//Lista de sprites por estado
lista_sprites = [spr_player_parando,spr_player_idle];
indice_sprite = 0;

//variaveis do level
chao = false;
chao_tinta = false;
tile_set_tinta = layer_tilemap_get_id("tl_tinta");
dano = false

//animaçao da porta
abrir_porta = false

//Resolve problema do teto
//teto = false;

//Variaveis de inputs
right = false;
left  = false;
jump  = false;
poder = false;


//Variavel com a minha lista de colisoes
//pegando a minha layer
var _layer = layer_tilemap_get_id("tl_level")
colisoes = [obj_parede, _layer, obj_caixa, obj_espinhos]
//Diraçao que estou olhando
dir = 1;


//Variaveis dos estados
estado = noone;


#endregion





#region metodos

//Metodo para pegar inputs
pega_input = function()
{
  
    right = keyboard_check(ord("D"))
    left  = keyboard_check(ord("A")) 
    jump  = keyboard_check_pressed(vk_space)
    //Este é para quando player solta o espaço
    jump_r =  keyboard_check_released(vk_space)   
    tinta = keyboard_check_pressed(vk_alt)
    sprint_shift = keyboard_check(vk_shift)
}

//Metodo de correr
sprint = function ()
{
    pega_input()
    
    if(sprint_shift)
    {
        max_velh = max_velh_sprint
    }
    else
    {
    	max_velh = 1
    }
}


//Metodo do coyote
coyote_jump = function()
{
    checa_chao();
    
    //Nao estou tocando no chao
    if(!chao)
    {
        coyote_timer_atual--;
    }
    else // Ou seja estou tocando no chao
    {
        coyote_timer_atual = coyote_timer
    }
}       
   

buffer_pulo = function ()
{
    checa_chao();
    
    pega_input()
    
    if(!chao && jump)
    {
        pulo_timer_atual = pulo_timer
        
    }
    
    if(!chao)
    {
        pulo_timer_atual--
    }
}

//metodo de movimento
aplica_velocidade = function() 
{
   
    checa_chao();
    //aplicando os inputs na velh
    velh = (right - left) * max_velh;
    
   
    
    //aplicando a gravidade
    //Se eu nao estou tocando no chao, eu aplico a gravidade a minha velv
        if(!chao)
        {
           velv += grav;
            
            if(place_meeting(x,y + 5,obj_espinhos))
            {
            estado = estado_dano;
            }
        }
    //caso contrario eu zero o meu velv
        else //estou no chao
        {
            
        	velv = 0;
            
            //vou arredondar a possicao do y dele
            y = round(y);
            
            //Se apartei espaço pulo OU eu tenho o buffer do pulo
            if(jump or pulo_timer_atual)
            {
                velv = -max_velv;
                
                //zero meu pulo timer atual
                pulo_timer_atual = 0
            }
            
        }
    
        if(place_meeting(x + velh,y,obj_espinhos))
            {
            estado = estado_dano;
            }
    //Limitando a velocidade vertical do player
    velv = clamp(velv, -max_velv, max_velv)
    
   
    
    
    
  
    
}


// Se eu estou dentro do one way, eu removo ele da colisao
removendo_colisao_one_way = function ()
{
    //checando se eu estou colidindo com o one way
    if (instance_place(x,y, obj_parede_one_way))
    {
        //Eu vou verificar se ele esta na minha lista de colisao
        if(array_contains(colisoes, obj_parede_one_way))
        {
            //Eu vou remover ele da lista
            //pegar o indice dele na lista
            var _ind = array_get_index(colisoes,obj_parede_one_way);
            //Removendo da lista
            array_delete(colisoes, _ind, 1);
        }
}
}





ajusta_escala = function ()
{
    //Se eu apertei para a direita, eu olho para a direita
    //Se meu velh nao for  0, ai eu mudo o xscale
    //caso a funçao sign estivesse sem a condicao if o player so se desenharia se tivesse um botao sendo
    //apertado
    if(velh != 0)
    {
        dir = sign(velh);
    }
}



movimento = function()
{
      //usando o move and collide horizontal
    move_and_collide(velh, 0, colisoes, 4);
    
    //Usando o move and collide vertical
    move_and_collide(0, velv, colisoes, 24);
}




checa_chao = function ()
{
    chao = place_meeting(x, y + 1, colisoes)
    
    chao_tinta = place_meeting(x, y + 1, tile_set_tinta)
    
}




//Metodo para trocar sprite
troca_sprite = function ( _sprite = spr_player_idle)
{
   if(sprite_index != _sprite)
    {
     sprite_index = _sprite
        
        image_index = 0   
    }  
}

acabou_animacao = function ()
{
  var _spd = sprite_get_speed(sprite_index) / FPS;
    if(image_index + _spd >= image_number)
    {
        return true;
    }
    
}

estado_pega_powerup = function()
{
    estado = estado_powerup_inicio
}

estado_pega_chave = function()
{
    global.chaves++
    estado = estado_pega_chave_inicio
}

//Metodo para fazer a transiçao de sprites
transicao_sprites = function ()
{
    troca_sprite(lista_sprites[indice_sprite]);
    
    //checando se acabou a animaçao da sprite atual
    if(acabou_animacao())
    {
        //Eu vou para a proxima sprite da lista
        //Checando se o array ainda tem mais sprites
        var _qtd = array_length(lista_sprites) - 1;
        //Se o indice da sprite ainda n chegou no limite do array eu posso avançar na lista
        if(indice_sprite < _qtd)
        {
            indice_sprite++
        }
    }
}

troca_estado = function (_estado = estado_parado, _lista_sprites = [spr_player_idle])
{
    estado = _estado
    indice_sprite = 0;
    lista_sprites = _lista_sprites
}

//Metodo dos estados
estado_parado = function ()
{
    //Se eu nao vou usar o buffer do pulo eu zero o velv
    if(pulo_timer_atual ==0) velv = 0;
    velh = 0;
    aplica_velocidade()
    //Codigo
    //Logica
    //Do estado parado

    transicao_sprites()
    
    
    if(left != right)
    {   
        troca_estado(estado_movendo,[spr_player_iniciando_movimento, spr_player_move])
    }
    
    //Se eu apertei o pulo ou tenho o buffer de pulo
    if(jump or pulo_timer_atual)
    {
        troca_estado(estado_pulo,[spr_player_jump_inicia,spr_player_jump_up])
        instance_create_layer(x,y,"Particulas",obj_pulo_particula) 
        
        //pulei eu me estico para cima
        efeito_squash(.7, 1.7);
        
        
    }
    
    if(!chao)
    {
        estado = estado_pulo;
    }
  
  
        if(tinta && poder == true && chao_tinta)
    {
        estado = estado_entra_tinta
        //troca_estado(estado_entra_tinta,[spr_player_tinta_entrar])
    }
    
        abrindo_porta()
        empurrar_caixa()
       
    }

abrindo_porta = function()
{
    //Checando se tem colisao com uma porta
    //identificando a porta , x + velh porque velh pode ser positivo ou negativo ou seja direita ou esquerda
    var _porta = instance_place(x + velh, y, obj_porta); 
    
    //Se houve colisao com a porta eu abro a porta
  
    if(_porta)
    {
        //Vendo se tenho chaves
        //Checar se a porta esta no estado de fechado
        //Checar se a parta esta no estado correto
        if(global.chaves > 0  && _porta.estado == "fechada")
        {
           
            //Vou abrir
            _porta.estado = "abrindo";
            
            //Perco a minha chave
            global.chaves--
            
            
        }
    }
    
}


estado_movendo = function ()
{
    aplica_velocidade()
    
    
    transicao_sprites();
    
    //Voltando para o estado parado
     if(velh == 0)
    {   
        troca_estado(estado_parado,[spr_player_parando, spr_player_idle])
    }
    if(jump)
    {
    //estado = estado_pulo
    troca_estado(estado_pulo,[spr_player_jump_inicia])
    instance_create_layer(x,y,"Particulas",obj_pulo_particula)
    efeito_squash(.7, 1.7); 
    
    }

    
        if(tinta && poder == true && chao_tinta)
    {
        estado = estado_entra_tinta
        //troca_estado(estado_entra_tinta,[spr_player_tinta_entrar])
    }
    if(!chao)
    {
        estado = estado_pulo
    }
    
 
    
    abrindo_porta()
    empurrar_caixa()
    
}


estado_pulo = function ()
{
    static _inicio_pulo = true;
    
    if(_inicio_pulo)
    {
        //Acabei de entrar nesse estado
        //Eu vou diminuir a quantidade de pulos em 1
        qtd_pulos_atual--;
        
        //Colocar o inicio do pulo como false
        _inicio_pulo = false;
    }
    
    //Se eu estou dentro do timer do coyote eu posso pular ainda
    if(jump && coyote_timer_atual > 0)
    {
        velv = -max_velv
        
        instance_create_layer(x,y,"Particulas", obj_pouso_particula)
        efeito_squash(.7, 1.7);
        coyote_timer_atual = 0
    }
    
    
    aplica_velocidade()
    
    //Se eu bater na parede subindo eu zero a minha velv
    //So vou contar a parede e o tileset do level
    var _layer = layer_tilemap_get_id("tl_level")
    var _colisoes = [obj_parede, _layer]
    if(place_meeting(x, y + sign(velv), _colisoes))
{
    velv = 0;
}
    if(place_meeting(x,y - 5,obj_espinhos))
            {
            estado = estado_dano;
            }
    
        if( velv < 0)
        {
          //troca_sprite(spr_player_jump_up)
            transicao_sprites()
           //Removendo a parede one way da lista
          
            //Checando se nas minhas colisoes o parede one way esta la
            if(array_contains(colisoes, obj_parede_one_way))
        {
            
            //achando a posiçao do parde one way
            var _ind = array_get_index(colisoes, obj_parede_one_way)
            //removendo o parede one way das minhas colisoes
            array_delete(colisoes,_ind,1)
            
        }
            
            //Se o jogador soltou o botao de pular eu paro de subir
            if(jump_r)
            {
                //Corto pela metade o seu velv
                velv *= 0.5
            }
           
        }
    
        else
        {
          //fazendo ele trocar a lista de sprites
          lista_sprites = [spr_player_jump_inicio_queda, spr_player_jump_down]
          transicao_sprites()
            
            
            
            //Se eu nao estou a tocar na parede one way
            if(!place_meeting(x,y,obj_parede_one_way))
        {
            //Eu vou colocar o nosso parede one way no array
            //So coloco ele se ele ainda nao existir no array
            if(!array_contains(colisoes, obj_parede_one_way))
            {
                array_push(colisoes, obj_parede_one_way)
            }
           
        }
          
        //Se eu apertei pular eu pulo de novo e ainda tiver saltos disponiveis
        //if(jump && qtd_pulos_atual > 0)
        //{
            ////Ajustando as sprites
            //lista_sprites = [spr_player_jump_inicia,spr_player_jump_up];
            //transicao_sprites()
            //instance_create_layer(x,y,"Particulas", obj_pouso_particula)
            //efeito_squash(.7, 1.7); 
            //velv = -max_velv;
            //qtd_pulos_atual--;
        //}   	
            
         
        }
        if (chao)
        { 
            //Avisando que o inicio do pulo vai ser true
            _inicio_pulo = true
            //Resetando a quantidade de pulos
            qtd_pulos_atual = qtd_pulos;
            
            troca_estado(estado_parado,[spr_player_jump_pouso,spr_player_idle])
            instance_create_layer(x,y,"Particulas", obj_pouso_particula)
            efeito_squash(1.5, 0.5)
        }
            
    
} 

estado_powerup_inicio = function ()
{
    
        
   
    troca_sprite(spr_player_powerup_inicio)
    
    velh = 0
    

   
   

    
    
    //Indo para o meio da animaçao
    //quando acabar a animaçao eu mudo de estado
    if(acabou_animacao())
    {
        //troquei o estado
        estado = estado_powerup_meio;
    }
}

estado_powerup_meio = function ()
{
    troca_sprite(spr_player_powerup_meio)

    
    
    //Eu so vou sair deste estado se nao existe mais particulas do efeito powerup
    if(!instance_exists(obj_part_powerup))
{
    estado = estado_powerup_final;
}
    
}

estado_powerup_final = function ()
{
    troca_sprite(spr_player_powerup_final)
    if(acabou_animacao())
    {
        //estado = estado_parado;
        troca_estado()
    }
}

estado_entra_tinta = function ()
{
   
    velh = 0
    troca_sprite(spr_player_tinta_entrar)
    
    
    //Se a minha particula nao existe eu crio ela
    if(!instance_exists(obj_tinta_entra_particulas))
    {
        instance_create_depth(x, y, depth - 1, obj_tinta_entra_particulas)
    }
    
    //if(image_index > 10)
    if(acabou_animacao())
    {
        //estado = estado_dentro_tinta
        troca_estado(estado_dentro_tinta, [spr_player_tinta_inicio,spr_player_tinta_loop])
    }
   
   
}

estado_dentro_tinta = function ()
{
    //troca_sprite(spr_player_tinta_loop)
    transicao_sprites()
    
    aplica_velocidade()
    
    velv = 0
    
    
    
    
    //Eu vou trocar a minha mascara de colisao
    mask_index = spr_player_tinta_loop;
    
    //Se eu nao estou a tocar no chao eu paro - o meu X vai ser o meu x atual + o resultado do meu velh
    // * um numero que seria a mascara de colisao visto que a nossa mascara é sempre a do player idle temos 
    // de ir testando até ficar satisfeitos, depois o y + 1 pq se fosse zero o objeto ia parar logo
    var _parar = !place_meeting(x + (velh * 18), y +1, tile_set_tinta)
    if(_parar)
    {
        velh = 0
    }
    
    //if(keyboard_check_pressed(vk_alt) && right = false && left = false)
    var _objeto_cavalete = !place_meeting(x, y - 4, obj_cavalete)
    if(tinta && _objeto_cavalete )
    {
        instance_create_layer(x,y,"Particulas", obj_tinta_sair_particulas)
        //estado = estado_sai_tinta
        troca_estado(estado_sai_tinta,[spr_player_tinta_fim])
    }
}






estado_sai_tinta = function ()
{
    velh = 0
    //troca_sprite(spr_player_tinta_sair)
    transicao_sprites()
    
    
    mask_index = spr_player_idle;
    
    if(acabou_animacao())
    {
        
        //estado = estado_parado;
        troca_estado(estado_parado,[spr_player_tinta_sair,spr_player_idle])
    }
     
    
}

estado_pega_chave_inicio = function()
{
     troca_sprite(spr_player_powerup_inicio)
     velh = 0
    
   
    
     if(acabou_animacao())
    {
        //troquei o estado
        estado = estado_pega_chave_fim;
    }
}



estado_pega_chave_fim = function()
{
    troca_sprite(spr_player_powerup_final)
    
    if(acabou_animacao())
    {
        //troquei o estado
        estado = estado_parado;
    }
}

empurrar_caixa = function ()
{
    //Checando se tem colisao com uma porta
    //identificando a porta , x + velh porque velh pode ser positivo ou negativo ou seja direita ou esquerda
    var _caixa = place_meeting(x + velh , y, obj_caixa); 
    
    //Se houve colisao com a porta eu abro a porta
  
    if(_caixa)
{
    estado = estado_empurra_caixa_inicio
    
}
    
}

estado_empurra_caixa_inicio = function()
{
    
    troca_sprite(spr_player_empurrar_inicio)
    
    if(acabou_animacao())
    {
        //troquei o estado
        estado = estado_empurra_caixa_meio;
    }
       
}

estado_empurra_caixa_meio = function()
{
    
 troca_sprite(spr_player_empurrar_loop); 
    
 // aplicar movimento
 aplica_velocidade();
 //variavel variavel para deixar mais bonito 
 var _vel = velh; 
    
//Verificar colisão com caixa APÓS aplicar movimento
 var _caixa = instance_place(x + _vel, y, obj_caixa);
    
    

//Se esta a tocar na caixa 
if (_caixa)
{ 
    //verificar se a caixa esta a ir no sentido positivo ou negativo para depois a caixa nao entrar na parede
    if (_vel > 0) 
    {    
        var desloc = sprite_width/4;
    } 
    else 
    {
        var desloc = -sprite_width/4;
    }
        // Antes de mover a caixa verificar se nao esta em contacto com a parede 
        if (!place_meeting(_caixa.x + desloc, _caixa.y, obj_parede))
         { 
             // nao esta em contacto com a parede a caixa mexe
            _caixa.x += _vel;
             // Agora mexe o player 
            x += _vel;
         } 
        else
         {
             // Esta a tocar com a parede o movimento é anulado
             velh = 0; 
         }
}
    else 
    {
        //Não encontrou caixa → movimento normal 
        x += _vel;
    }
        

        
// Se o player largar o movimento → finaliza animação 
if (!left && !right) 
{ 
estado = estado_empurra_caixa_fim; 
}
    
}


estado_empurra_caixa_fim = function ()
{
   
    
    troca_sprite(spr_empurrar_final)
    
    if(acabou_animacao())
    {
        
        //troquei o estado
        troca_estado(estado_parado, [spr_player_idle]);
    }
}

estado_dano = function ()
{
    troca_sprite(spr_player_dano)
    velv = 0
    velh = 0
    if(!dano)
{
    audio_play_sound(snd_dano, 0, 0)
    dano = true
}

    
    if(image_index > 2)
{
    cria_transicao_inicial(room)
    global.chaves = 0;
}
}
#endregion


#region debug

view_player = noone

//Metodo de debug

roda_debug = function ()
{
    //Se nao ta em debug ele so sai do metodo
    //if(!global.debug) return;
    
    show_debug_overlay(1)
    
    //Criando os meus dbugs dentro do view
    view_player = dbg_view("View player", 1, 40, 100, 300, 400)

    dbg_watch(ref_create(self, "velv"), "velv")
    
    //Podendo mudar o max velv dele
    dbg_slider(ref_create(self, "max_velv"), 0, 10, "Max velv", .1)
    //Ajustando a grav
    dbg_slider(ref_create(self, "grav"), 0, 1, "Gravidade", .01)

    
    
}

ativa_debug = function ()
{
    //Se o jogo nao esta no modo debug ele nao faz nada do modo debug
    if(!DEBUG_MODE)return
    
    
    
    if (keyboard_check_pressed(vk_tab))
{
    //Se o debug é true ele fica false e se for false ele fica true
    global.debug = !global.debug
    
    //Se o jogo esta no modo debug eu rodo debug
    if(global.debug)
    {
        roda_debug()
    }
    else
    {
        show_debug_overlay(0)
    	//Se a minha view existe e eu nao estou em modo debug eu deleto ela
        if (dbg_view_exists(view_player))
        {
            dbg_view_delete(view_player);
        }
    }
}
}



#endregion

//As ultimasc oisas que eu faço no create
//Definindo o estado inicial do player
estado = estado_parado;