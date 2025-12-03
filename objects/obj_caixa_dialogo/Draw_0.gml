draw_self();
 //Se eu nao devo desenhar texto eu saio do evento
if(!desenhar_texto)exit;
    
var _marg = 3;
var _x = x - sprite_width/2 + _marg
var _y = y - sprite_height/2 + _marg
var _larg = (sprite_width * 10) - (_marg * 20)

//Criando o meu texto do scribble
var _txt = scribble(texto).starting_format("fnt_dialogo",c_white);

//Ajustando a escala
_txt = _txt.scale(0.09);

//Fazendo ele caber na caixa
_txt = _txt.wrap(sprite_width - _marg * 2)



//Desenhando o texto do scribble
_txt.draw(_x,_y, typist);


