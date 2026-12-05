# Modelos 3D

- `chaveiro.scad` / `chaveiro.stl`: ficha-chaveiro com bolso para tag NFC NTAG213 (25 mm).
  - Pausa para a tag em **Z = 1,8 mm**; troca de cor opcional em **Z = 3,6 mm**.
- `chaveiro-logo.stl`: versão com o logo (`logo.svg`), pronta para imprimir.
- **Com o logo da empresa:** salve o SVG oficial (só o símbolo, uma cor) como `models/logo.svg` e gere:

```bash
openscad -D usar_logo=true -D logo_largura=28 -o models/chaveiro-logo.stl models/chaveiro.scad
```

Ajustes: `logo_largura` (mm), `logo_y` (sobe/desce), `logo_rot` (gira).
