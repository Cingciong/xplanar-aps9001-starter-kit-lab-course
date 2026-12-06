"""Nanosi numery komponentow na zdjecie szafy (cabinet-original.jpg).
Opis komponentow jest w instrukcji (main.tex, sekcja Szafa sterownicza), nie na obrazie.
Uzycie: python annotate-cabinet.py   (w folderze szafa-sterownicza)
"""
from PIL import Image, ImageDraw, ImageFont, ImageOps

K = 2.02  # wspolrzedne podane na podgladzie o szerokosci 2000 px
ORANGE = (232, 90, 10)  # bkorange z main.tex
# nr: (punkt numeru, [punkty, na ktore wskazuje strzalka])
ITEMS = {
    1: ((300, 300), [(262, 450)]),                    # -CO1 CX2500
    2: ((650, 555), []),                              # -A1 CX2062
    3: ((1060, 270), [(1030, 470), (1138, 425)]),     # -A2 CX2100 + jego zacisk zasilania
    4: ((1175, 250), [(1180, 435)]),                  # -ST1
    5: ((1255, 250), [(1215, 435)]),                  # -ST2
    6: ((1370, 520), []),                             # -G1
    7: ((1545, 520), []),                             # -G2
    8: ((1615, 770), [(1668, 590)]),                  # -K1
    9: ((1745, 330), [(1740, 550)]),                  # -F1
    10: ((1880, 425), [(1805, 470)]),                 # -X zlaczka
    11: ((840, 735), [(960, 765)]),                  # -M1 wentylator
    12: ((1575, 75), [(1640, 85)]),                   # -S1 STOP
    13: ((110, 300), [(195, 325), (222, 598)]),       # przewody -WA / -WC
    14: ((1790, 215), [(1795, 295)]),                 # wpust RJ45
    15: ((1580, 905), [(1700, 890)]),                 # PE
}

im = ImageOps.exif_transpose(Image.open('cabinet-original.jpg')).convert('RGB')
d = ImageDraw.Draw(im)
font = ImageFont.truetype('C:/Windows/Fonts/arialbd.ttf', 64)
R = 50
for n, ((mx, my), targets) in ITEMS.items():
    mx, my = mx * K, my * K
    for tx, ty in targets:
        tx, ty = tx * K, ty * K
        d.line([(mx, my), (tx, ty)], fill='white', width=14)
        d.line([(mx, my), (tx, ty)], fill=ORANGE, width=7)
        d.ellipse([tx - 14, ty - 14, tx + 14, ty + 14], fill=ORANGE, outline='white', width=4)
for n, ((mx, my), _) in ITEMS.items():
    mx, my = mx * K, my * K
    d.ellipse([mx - R, my - R, mx + R, my + R], fill=ORANGE, outline='white', width=7)
    d.text((mx, my + 2), str(n), font=font, fill='white', anchor='mm')
im.save('cabinet-annotated.png', optimize=True)
small = im.resize((2400, round(im.height * 2400 / im.width)), Image.LANCZOS)
small.save('cabinet-annotated-instruction.jpg', quality=88)
small.resize((1600, round(small.height * 1600 / 2400))).save('_podglad.png')
