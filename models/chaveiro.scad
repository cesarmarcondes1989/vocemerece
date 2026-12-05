// Chaveiro NFC — Universo do Time 2026
// Ficha plana igual para todos: corpo + planetinha OU logo (SVG) em relevo + bolso escondido para a tag NFC.
// Para usar o logo: salve o SVG oficial como models/logo.svg e gere com:  openscad -D usar_logo=true -o chaveiro-logo.stl chaveiro.scad
// Imprime deitado, sem suporte, ~12–15 min por peça. Identidade de cada pessoa fica na TAG, não no plástico.
//
// COMO IMPRIMIR
//  1. Use chaveiro.stl e duplique no fatiador: 20 por placa (cama 256 mm) ou 12 (cama 220 mm).
//  2. Adicione PAUSA no início da camada Z = 1.8 mm  -> cole uma tag NTAG213 de 25 mm em CADA bolso.
//  3. (Opcional, 2 cores) Adicione TROCA DE FILAMENTO em Z = 3.6 mm -> o planetinha sai em outra cor.
//  4. Camada 0.2 mm, 15–20% de preenchimento, 3 paredes (a argola puxa o furo).
//  Nada de filamento com pó metálico: metal bloqueia o NFC.

/* [Corpo] */
corpo_d     = 42;    // diâmetro do disco (tag de 25 mm + margem)
base_h      = 3.6;   // espessura do corpo
aba_d       = 15;    // aba da argola
aba_y       = 27;    // distância do centro até a aba
furo_d      = 5.2;   // furo da argola (argola de 25 mm / corrente bolinha)
/* [Logo] */
// Coloque o SVG oficial do logo em models/logo.svg (só o símbolo, uma cor, fundo transparente).
// usar_logo = true troca o planetinha pelo logo em relevo.
usar_logo   = false;
logo_arquivo = "logo.svg";
logo_largura = 28;   // largura do logo em mm (cabe no disco de 42 mm com margem)
logo_y       = -1;   // ajuste fino da posição vertical
logo_rot     = 0;
/* [Relevo do planeta] */
relevo_h    = 0.8;   // altura do relevo (troca de cor em base_h)
planeta_d   = 17;
anel_ext    = [32, 9.5];
anel_esp    = 1.6;
anel_rot    = -20;
/* [Tag NFC] */
tag_d       = 26;
tag_z       = 1.2;
tag_prof    = 0.6;
/* [Verso] */
texto_verso = "universodotime.com.br";

$fn = 96;
echo(str(">>> PAUSA para a tag em Z = ", tag_z + tag_prof, " mm"));
echo(str(">>> (opcional) TROCA DE COR em Z = ", base_h, " mm"));

module silhueta() {
  hull() {
    circle(d = corpo_d);
    translate([0, aba_y]) circle(d = aba_d);
  }
}

module anel2d() {
  rotate(anel_rot) difference() {
    scale([anel_ext[0] / 2, anel_ext[1] / 2]) circle(1);
    scale([(anel_ext[0] - 2 * anel_esp) / 2, (anel_ext[1] - 2 * anel_esp) / 2]) circle(1);
  }
}

module estrela(r = 1.6) {
  polygon([for (i = [0 : 7]) let(a = i * 45, rr = i % 2 ? r * 0.38 : r) [rr * cos(a + 90), rr * sin(a + 90)]]);
}

module logo2d() {
  // centraliza o SVG e escala pela largura pedida
  translate([0, logo_y]) rotate(logo_rot)
    resize([logo_largura, 0], auto = true)
      import(logo_arquivo, center = true);
}

module relevo() {
  if (usar_logo) translate([0, 0, base_h - 0.01]) linear_extrude(relevo_h + 0.01) logo2d();
  else translate([0, 0, base_h - 0.01]) linear_extrude(relevo_h + 0.01) {
    difference() {
      circle(d = planeta_d);
      // o anel "passa na frente" do planeta: recorta uma faixa fina pra dar profundidade
      rotate(anel_rot) translate([0, -anel_ext[1] / 2 + 0.2]) square([anel_ext[0], 0.8], center = true);
    }
    anel2d();
    translate([-13, 11]) estrela(1.8);
    translate([14, -10]) estrela(1.3);
    translate([11, 13]) estrela(1);
  }
}

module verso() {
  // texto gravado no fundo (espelhado para ler pelo lado de trás)
  translate([0, 0, -0.01]) linear_extrude(0.5) mirror([1, 0, 0]) {
    translate([0, 3]) text(texto_verso, size = 2.25, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    translate([0, -3]) text("encoste o celular", size = 2.6, halign = "center", valign = "center", font = "Liberation Sans");
  }
}

difference() {
  union() {
    linear_extrude(base_h) silhueta();
    relevo();
  }
  translate([0, aba_y, -1]) cylinder(d = furo_d, h = 20);
  translate([0, 0, tag_z]) cylinder(d = tag_d, h = tag_prof);
  verso();
}
