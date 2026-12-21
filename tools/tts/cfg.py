"""필리핀어(fil) 음성 설정 — 12-21 문법 세션. 본문 칸 이름은 태국어앱에서 물려받아 'th'."""
def voices(nat, extra):
    v = {'am': f'A young {nat} man in his twenties, clear and gentle voice', 'af': f'A young {nat} woman in her twenties, clear and soft voice',
         'man_y': f'A {nat} man around twenty, natural and clear voice', 'man_m': f'A {nat} man in his forties, steady and calm voice',
         'man_o': f'A {nat} man in his seventies, aged and gentle voice', 'woman_y': f'A {nat} woman around twenty, natural and clear voice',
         'woman_m': f'A {nat} woman in her forties, composed and kind voice', 'woman_o': f'A {nat} woman in her seventies, aged and warm voice'}
    v.update({k: d.format(nat=nat) for k, d in extra.items()})
    return {k: {'desc': d} for k, d in v.items()}


LC = 'fil'; TK = 'th'; WL = 'tl'; WHISPER = True; PASS = 0.80; CHW = 1.0; END = '.'; REFLEN = (35, 95)
KEEP = r'[^a-zñ0-9]'
CAST = {}
TITLES = [(r'^(Lola|Lolang)', 'woman_o'), (r'^(Lolo)', 'man_o'), (r'^(Aling|Tita|Nanay|Manang|Ginang|Ma.am|Mrs)', 'woman_m'),
          (r'^(Mang|Tito|Tatay|Manong|Ginoong|Father|Sir|Dok|Coach)', 'man_m'), (r'^(Ate|Miss|Ms\.)', 'woman_y'), (r'^Kuya', 'man_y')]
GENDER = {**{n: 'm' for n in 'Migs Nico Carlo Sam Dennis Paolo Renz Dan Gab Jun Joey Marco Kiko Jun-jun Bogs Jopet Miguel Jhun Mark Jomar Dong Rex Jay Barista'.split()},
          **{n: 'f' for n in 'Andrea Trish Jessa Mika Grace Bianca Kat Trina Joy Liza Kim Jess Jem Bea Kristine Ella Nicole Jasmine Paula Aileen Jen Rica Mylene Pharmacist Receptionist Teller'.split()}}
VOICES = voices('Filipino', {})
FILL = {'{name}': {'m': {'text': 'Alex', 'rd': '알렉스', 'ko': '알렉스'}, 'f': {'text': 'Stella', 'rd': '스텔라', 'ko': '스텔라'}},
        '{country}': {'text': 'Canada', 'rd': '까나다', 'ko': '캐나다'}, '{city}': {'text': 'Toronto', 'rd': '또론또', 'ko': '토론토'}, '{lang}': {'text': 'Ingles', 'rd': '잉글레스', 'ko': '영어'}}
