#!/usr/bin/env python3
"""빈도표 낱말에 기본형(어근) 후보를 붙인다 — 규칙으로 접사를 떼고, 뗀 꼴이 말뭉치에 실제로 있는 낱말일 때만 받아들인다.

  python3 tools/cliff/lemma_fil.py <말뭉치 폴더> data/cliff/fil_top2500_spoken_flag.csv data/cliff/fil_top2500_spoken_lemma.csv
- 이음말(-ng·-g: akong → ako, isang → isa)·줄임('y, 't)을 먼저 뗀다.
- 접사: 앞(nag·mag·na·ma·naka·maka·nakaka·makaka·nagpa·magpa·pina·ipina·ipa·i·pag·pagka·ka·pinag·nakapag·makapag·pinaka·napaka·pang·pam·pan),
  가운데(-um-·-in-), 뒤(-in·-hin·-an·-han), 첫 마디 되풀이(kakain → kain). 여러 번 떼어 본다.
- 받아들이는 어근: 말뭉치에 30번 넘게 나온 3글자 넘는 낱말, 또는 ROOTS 에 손으로 적은 짧은 어근.
- KEEP(기능어·굳은 말)은 쪼개지 않는다. FIX 는 규칙이 틀리는 낱말을 손으로 바로잡은 것 — 순위표를 읽으며 더한다.
규칙이 만든 것은 후보다(확정은 사람·검수). 출력 칸: lemma, how(규칙 이름 또는 fix/keep).
"""
import csv, sys
from collections import Counter
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
from cliff_fil import load

KEEP = set('''ang sa na ng mo ko ako mga ka hindi at lang siya may ba kung si ito niya para ay pero pa ni alam di nang tayo gusto natin
wala lahat kaya naman ano rin dahil sila kayo nila dito ngayon bakit po kami kailangan namin akin dapat tao iyon o mas kay anak nasa paano
kahit oo ikaw nga kasi isa baka kapag talaga araw rito parang din mula kita saan kanya bahay oras noong tungkol sino iyo iyan kasama iba bata
doon tapos bago taon bagay nito sarili babae maging ayaw loob ninyo akala sana ilan tama totoo asawa lugar pamilya kaibigan trabaho siguro
ayos pera mundo lalaki pala mahal naku salamat maaari maraming marami mabuti masama maganda ganito ganyan ganoon ganun gano'n paraan kanina
mamaya kahapon bukas minsan lagi palagi lamang man muna ulit nina sina kina mismo habang hanggang upang ngunit subalit kundi kaysa
pangalan panahon pangako paligid pamamagitan kailan kanila kanino kaunti katulad kapatid kamay kanan kaliwa kalahati
nanay tatay mama papa kuya ate lola lolo tito tita ina ama inay itay manong
maaga malapit malayo malaki maliit mahirap madali masaya malungkot matanda mabilis mabagal mainit malamig masarap mahaba maikli mataas mababa
magaling mahusay marunong masakit mayroon meron mayaman mahina malakas malinis marumi mabait matalino
umaga gabi hapon tanghali linggo buwan minuto sandali kanin tubig pagkain inumin
naging nakaraan nakalipas makalipas nandito nandiyan nandoon narito nariyan naroon nasaan paumanhin pasensya patawad
ina mana mani sana kana nana pana mina pinto pinas pina nina tina gina dina lina inay inan kain kanan'''.split())
ROOTS = set('uwi alis ayos isip inom upo iyak asa ibig una uli ulit alam away ingat init ilaw ulan usap utos uri ubos abot akyat alaga'.split())
FIX = {'gawin': 'gawa', 'ginawa': 'gawa', 'gagawin': 'gawa', 'ginagawa': 'gawa', 'sabihin': 'sabi', 'sinabi': 'sabi', 'sinasabi': 'sabi',
       'sasabihin': 'sabi', 'nakita': 'kita', 'makita': 'kita', 'nakikita': 'kita', 'makikita': 'kita', 'kunin': 'kuha', 'kinuha': 'kuha',
       'kukunin': 'kuha', 'kumuha': 'kuha', 'bigyan': 'bigay', 'binigyan': 'bigay', 'ibigay': 'bigay', 'binigay': 'bigay', 'ibinigay': 'bigay',
       'tingnan': 'tingin', 'tignan': 'tingin', 'tiningnan': 'tingin', 'dalhin': 'dala', 'dinala': 'dala', 'dadalhin': 'dala',
       'sundin': 'sunod', 'sundan': 'sunod', 'bilhin': 'bili', 'binili': 'bili', 'bumili': 'bili', 'hintayin': 'hintay', 'kainin': 'kain',
       'inumin': 'inom', 'uminom': 'inom', 'pakinggan': 'kinig', 'makinig': 'kinig', 'nakikinig': 'kinig', 'pumunta': 'punta', 'pupunta': 'punta',
       'nangyari': 'yari', 'mangyari': 'yari', 'nangyayari': 'yari', 'mangyayari': 'yari', 'pangyayari': 'yari',
       'namatay': 'patay', 'mamatay': 'patay', 'mamamatay': 'patay', 'pinatay': 'patay', 'patayin': 'patay', 'pumatay': 'patay',
       'nandito': 'dito', 'nandiyan': 'diyan', 'nandoon': 'doon', "'di": 'hindi', 'di': 'hindi', "'yon": 'iyon', "'yong": 'iyon', 'yung': 'iyon', "'yung": 'iyon',
       "'to": 'ito', "'yan": 'iyan', "'yo": 'iyo', "'kin": 'akin', "n'yo": 'ninyo', 'nyo': 'ninyo', "'wag": 'huwag', 'wag': 'huwag',
       "'pag": 'kapag', 'pag': 'kapag', "ano'ng": 'ano', 'anong': 'ano', 'meron': 'mayroon', "s'ya": 'siya', 'sya': 'siya', 'kase': 'kasi',
       'yan': 'iyan', 'yon': 'iyon', 'yun': 'iyon', "'yun": 'iyon', 'to': 'ito', 'dyan': 'diyan', 'nung': 'noong', 'nong': 'noong',
       'kayang': 'kaya', 'siyang': 'siya', 'bang': 'ba', 'kang': 'ka', 'pang': 'pa', 'nang': 'nang', 'lamang': 'lang', 'daw': 'raw', 'rin': 'din', 'rito': 'dito'}
FIX.update(dict(x.split(':') for x in '''
ibang:iba itong:ito naming:namin no'ng:noong n'ong:noong niyong:ninyo kaniya:kanya kaniyang:kanya malaman:alam nalaman:alam malalaman:alam kinalaman:alam
naniniwala:tiwala maniwala:tiwala maniniwala:tiwala bibigyan:bigay tutulungan:tulong tinulungan:tulong matutulungan:tulong tulungan:tulong
titingnan:tingin tinitingnan:tingin sinubukan:subok sinusubukan:subok susubukan:subok subukan:subok karamihan:dami nasaktan:sakit saktan:sakit
ipinanganak:anak humihingi:hingi mananalo:panalo nanalo:panalo nagulat:gulat mananatili:tili nanatili:tili manatili:tili nakalimutan:limot kalimutan:limot
nagkaroon:magkaroon magkakaroon:magkaroon hayaan:hayaan hahayaan:hayaan'''.split()))
KEEP |= set('malamang pagkakataon pagkakataong kasalanan kapangyarihan kasing panginoon kasaysayan kapitan salarin hardin makina sayang gulong kabilang dahilan magkaroon'.split())
FIX.update(dict(x.split(':') for x in '''iniligtas:ligtas makapaniwala:tiwala naniwala:tiwala binuksan:bukas bubuksan:bukas buksan:bukas kakayanin:kaya kayanin:kaya kasiyahan:saya mamamayan:bayan
tatanungin:tanong tanungin:tanong itinago:tago itinatago:tago tinago:tago pipiliin:pili pagpipilian:pili pipili:pili inaalala:alala naalala:alala
lumilipad:lipad sinimulan:simula simulan:simula pigilan:pigil utusan:utos inutusan:utos tapusin:tapos turuan:turo tinuruan:turo tanggihan:tanggi
pinoprotektahan:protekta poprotektahan:protekta pagkakaiba:iba kakaiba:iba kakaibang:iba hihingi:hingi hinihingi:hingi nando'n:doon do'n:doon
kaugnayan:ugnay ugnayan:ugnay lalake:lalaki hintayin:hintay nasa'n:nasaan sa'n:saan imbitahan:imbita dadaan:daan namamahala:bahala mamahala:bahala
inasahan:asa lumalaki:laki tingnan:tingin niligtas:ligtas pinanganak:anak lilipad:lipad tinatago:tago'''.split()))
KEEP |= set('ilong kamakailan ilegal ipinagmamalaki nagkataon pantalon babala'.split())
# 12-08 뜻풀이 1차에서 「조각·묶음의심」으로 잡힌 것 — 활용형은 어근으로, 줄임꼴은 본디 낱말로, 뜻이 다른데 한데 묶인 것은 가른다.
FIX.update(dict(x.split(':') for x in """
magiging:maging naging:maging nagiging:maging pagiging:maging naiintindihan:intindi maintindihan:intindi naintindihan:intindi maiintindihan:intindi
naaalala:alala maalala:alala nag-aalala:alala mag-alala:alala nag-alala:alala nagtatrabaho:trabaho magtatrabaho:trabaho darating:dating nakarating:dating
makarating:dating ayusin:ayos pagkamatay:patay nagpakamatay:patay namamatay:patay pinili:pili pumili:pili piliin:pili nawalan:wala mawalan:wala mawawalan:wala
hinihintay:hintay naghihintay:hintay maghihintay:hintay naghintay:hintay nakalipas:lipas lumipas:lipas lumipat:lipat lilipat:lipat ilipat:lipat manalo:panalo
natagpuan:tagpo pinag-uusapan:usap pinag-usapan:usap makipag-usap:usap nahulog:hulog nabanggit:banggit binanggit:banggit sumali:sali nangako:pangako
pagkakataong:pagkakataon itago:tago nagtatago:tago magtago:tago nakatago:tago tinutukoy:tukoy sumuko:suko susuko:suko sagutin:sagot gustong-gusto:gusto
nilagay:lagay natutunan:tuto matuto:tuto nanonood:nood manood:nood panoorin:nood manonood:nood napanood:nood pinapanood:nood napagtanto:tanto
nakakulong:kulong nakulong:kulong makulong:kulong makukulong:kulong nauunawaan:unawa maunawaan:unawa nagtataka:taka huminto:hinto niloloko:loko niloko:loko
nakinig:kinig makikinig:kinig manahimik:tahimik itapon:tapon bumuo:buo linisin:linis naranasan:danas natuklasan:tuklas mapagkakatiwalaan:tiwala
panatilihin:manatili manatili:manatili mananatili:manatili nanatili:manatili lumipad:lipad magmaneho:maneho nagmamaneho:maneho tumanggi:tanggi
kinakabahan:kaba nakakaraan:nakaraan mamuhay:buhay lumangoy:langoy pakisabi:sabi nagsisisi:sisi sinisisi:sisi inaresto:aresto talunin:talo huminga:hinga
ikinalulungkot:lungkot ngumiti:ngiti nami-miss:miss
tumayo:tumayo nakatayo:tumayo ilalim:ilalim ikalawang:dalawa ikalawa:dalawa uli:ulit
nakita:makita makita:makita nakikita:makita makikita:makita nakakita:makita nakitang:makita makakita:makita nakakakita:makita makitang:makita
ipakita:makita ipapakita:makita nagpakita:makita ipinakita:makita magpakita:makita magkita:magkita nagkita:magkita magkikita:magkita makipagkita:magkita kumita:kumita
kong:ko akong:ako mong:mo ring:din pong:po ngang:nga ding:din 'kong:ko mo'ng:mo ba'ng:ba na'ng:na sino'ng:sino isa't:isa ito'y:ito ko'y:ko ako'y:ako
ba't:bakit 'tong:ito no'n:noon n'on:noon nun:noon nu'n:noon nya:niya n'ya:niya sayo:iyo sakin:akin dun:doon d'on:doon ro'n:doon d'yan:diyan
gan'on:ganoon ganu'n:ganoon iyun:iyon yong:iyon yang:iyan kana:ka mayro'n:mayroon pa'no:paano 'tin:natin 'min:namin sa'tin:atin sa'min:amin 'no:ano ayoko:ayaw
""".split()))
# 낱말이 아닌 찌꺼기(낱글자·접사 조각) — lemma 를 비워 뒤 단계에서 뺀다
DROP = set("g m s n b t k p d l de mag nag mang la lala th".split())
# 12-08 Gemini 낱말 뜻 검수에서 나온 묶기 지적 — 철자 변이·이음말 붙은 꼴·접사 붙은 꼴을 본디 낱말로, 뜻이 다른 것은 가른다.
FIX.update(dict(x.split(':') for x in """
pwede:puwede sa'yo:iyo maraming:marami 'ko:ko e:eh gano'n:ganoon ganun:ganoon ganon:ganoon pasensya:pasensiya humingi:hingi maghintay:hintay sa'kin:akin
buong:buo tanging:tangi protektahan:protekta pangunahing:pangunahin palitan:palit bitawan:bitaw lagyan:lagay palakpakan:palakpak suriin:suri iba't:iba
maari:maaari ganiyan:ganyan pagkatao:tao katao:tao pakawalan:pakawalan kawalan:wala ipinagmamalaki:ipagmalaki aminin:aminin umamin:aminin
nangyari:mangyari nangyayari:mangyari mangyayari:mangyari mangyari:mangyari pangyayari:mangyari mangyaring:mangyari magulang:magulang kaharian:kaharian
""".split()))
DROP.add('uh')
PRE = ['nakakapag', 'makakapag', 'nakapag', 'makapag', 'nakaka', 'makaka', 'nagpapa', 'magpapa', 'nagpa', 'magpa', 'ipinag', 'ipina', 'pinaka', 'napaka',
       'pinag', 'pagka', 'naka', 'maka', 'pina', 'nag', 'mag', 'pag', 'ipa', 'nang', 'mang', 'pang', 'nam', 'mam', 'pam', 'nan', 'man', 'pan', 'na', 'ma', 'ka', 'pa', 'i']
V = 'aeiou'


def cands(w):
    """접사를 한 겹 벗긴 후보들."""
    out = []
    for p in PRE:
        if w.startswith(p) and len(w) - len(p) >= 3:
            out.append((w[len(p):].lstrip('-'), p + '-'))
    if len(w) > 4 and w[1:3] in ('um', 'in') and w[0] not in V:
        out.append((w[0] + w[3:], '-' + w[1:3] + '-'))
    if w[:2] in ('um', 'in') and len(w) > 4 and w[2] in V:
        out.append((w[2:], w[:2] + '-'))
    for s in ('hin', 'han', 'in', 'an'):
        if w.endswith(s) and len(w) - len(s) >= 3:
            b = w[:-len(s)]
            out.append((b, '-' + s))
            if b[-1] == 'u': out.append((b[:-1] + 'o', '-' + s))
            if b[-1] == 'r': out.append((b[:-1] + 'd', '-' + s))
    if len(w) > 4 and w[0] not in V and w[1] in V and w[2:4] == w[0:2]:
        out.append((w[2:], 'redup'))
    if len(w) > 3 and w[0] in V and w[1] == w[0]:
        out.append((w[1:], 'redup'))
    return out


def lemma(w, ok):
    if w in DROP: return '', 'drop'
    if w in FIX: return FIX[w], 'fix'
    if w in KEEP: return w, 'keep'
    if '-' in w and not w.startswith(('nag-', 'mag-', 'pag-', 'na-', 'ma-', 'i-', 'naka-', 'maka-', 'pang-', 'ka-', 'tag-')):
        return w, ''
    for lk in ('ng', 'g'):
        if w.endswith(lk):
            b = w[:-len(lk)]
            if (lk == 'ng' and b and b[-1] in V and ok(b)) or (lk == 'g' and b.endswith('n') and ok(b)):
                l, h = lemma(b, ok) if b not in KEEP else (b, '')
                return l, 'linker' + ('+' + h if h and h not in ('keep',) else '')
    seen, front = {w}, [(w.replace('-', ''), [])]
    for _ in range(3):
        nxt = []
        for cur, how in front:
            for c, h in cands(cur):
                if c in seen: continue
                seen.add(c)
                if ok(c) and (c in KEEP or not any(ok(x) for x, _ in cands(c))):
                    return c, '+'.join(how + [h])
                nxt.append((c, how + [h]))
        front = nxt
    return w, ''


def main(src, inp, outp):
    c = Counter()
    for t in load(src, 'spoken'): c.update(t)
    def ok(x): return x in ROOTS or (len(x) >= 4 and c[x] >= 30)
    rows = list(csv.DictReader(open(inp, encoding='utf-8')))
    with open(outp, 'w', newline='', encoding='utf-8') as fh:
        w = csv.writer(fh, lineterminator='\n'); w.writerow(list(rows[0].keys()) + ['lemma', 'how'])
        for r in rows:
            l, h = lemma(r['token'], ok)
            l = FIX.get(l, l)  # 규칙이 중간 꼴(saktan·sundan·bigyan)에서 멈춘 것을 어근까지
            w.writerow(list(r.values()) + [l, h])


if __name__ == '__main__':
    main(*sys.argv[1:4])
