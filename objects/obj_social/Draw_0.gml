draw_self();
 //Se eu nao devo desenhar texto eu saio do evento


//Criando o meu texto do scribble
var _txt = scribble("[wave][rainbow][scale, 2]Socials[/wave][/rainbow][/s]\n[tiktok] @rafinha11777 \n[instagram] @pulgadias77").starting_format("fnt_dialogo")


//Ajustando a escala
_txt = _txt.scale(0.2);


_txt = _txt.line_spacing(30);





//Desenhando o texto do scribble
_txt.draw(120,50, typist);
