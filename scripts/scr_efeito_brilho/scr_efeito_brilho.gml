//Inicia o efeito do brilho
//Voce usa essa funçao para inicializar as variaveis necessarias para o efeito de brilho
//Tambem podes definir a cor aqui
function inicia_efeito_brilho()
{
    xscale = 1;
    yscale = 1;
    dir    = 1;
    
    alpha_brilho = 0;
    cor_brilho   = c_white;
}

//Aplicando o efeito de brilho
//Voce usa essa funçao para fazer ele brilhar
//Voce também pode definir uma cor aqui
//Tambem podes definir a cor aqui
//Também podes definir a intensidade do brilho
//1 é o mais forte e 0 é inexistente
function aplica_efeito_brilho(_cor = c_white, _intensidade = 1)
{
    alpha_brilho = _intensidade
    cor_brilho = _cor
}

//Retornando para a cor original
//Usas a funçao no step para ele deixar de brilhar
//Voce também pode mudar a velocidade com que ele diminui o brilho
//1 é instantaneo e 0 nao faz nada
function retorna_efeito_brilho(_vel = 0.1)
{
    alpha_brilho = lerp(alpha_brilho,0, _vel)
}


//Funçao usada para desenhar o efeito do brilho
//So deves usar estas funçao depois de desenhares a sprite nunca antes
//Também a podes fazer manualmente usando as variaveis alpha brilho e cor brilho no image blend
function desenha_efeito_brilho()
{
    //Só preciso me desenhar se o alpha brilho for maior do que 0
    //Se o alpha brilho nao foi maior do que 0 eu saio da funçao
    if(alpha_brilho <= 0.01) return;
        
    
    shader_set(sh_muda_cor);
    draw_sprite_ext(sprite_index, image_index, x, y, xscale * dir, yscale, image_angle, cor_brilho, alpha_brilho)
    shader_reset();
}