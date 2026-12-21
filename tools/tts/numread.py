"""받아쓰기 숫자 → 필리핀어 회화의 읽기 후보(영어 수·타갈로그 수, 12-21 문법 세션 — id cefa0c9 qa.py 숫자 맞춤과 같은 방식)."""
import itertools, re
E = 'zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen'.split()
ET = '  twenty thirty forty fifty sixty seventy eighty ninety'.split(' ')
T = 'wala isa dalawa tatlo apat lima anim pito walo siyam'.split()


def en(n):
    if n < 20: return E[n]
    if n < 100: return ET[n // 10] + (' ' + E[n % 10] if n % 10 else '')
    for v, w in ((10 ** 6, ' million'), (1000, ' thousand'), (100, ' hundred')):
        if n >= v:
            k, r = divmod(n, v)
            return en(k) + w + (' ' + en(r) if r else '')


def tl(n):
    if n < 10: return T[n]
    if n == 10: return 'sampu'
    if n < 20: return 'labing-' + T[n - 10]
    if n < 100: return T[n // 10] + ('ng' if T[n // 10][-1] in 'aeiou' else '') + 'pu' + (" 't " + T[n % 10] if n % 10 else '')
    for v, w in ((10 ** 6, 'milyon'), (1000, 'libo'), (100, 'daan')):
        if n >= v:
            k, r = divmod(n, v)
            h = ('isang ' if k == 1 else tl(k) + (' na ' if tl(k)[-1] not in 'aeiou' else 'ng ')) + ('raan' if w == 'daan' and k > 1 and tl(k)[-1] in 'aeiou' else w)
            return h + (' at ' + tl(r) if r else '')


def reads(s):
    c = {' '.join(E[int(x)] for x in s)}
    if len(s) <= 9:
        n = int(s); c.add(en(n)); c.add(tl(n))
        if len(s) in (3, 4):
            c.add(en(int(s[:-2])) + ' ' + en(int(s[-2:])))
    return sorted(c)


def variants(raw):
    t = re.sub(r'(?<=\d)[.,:](?=\d)', '', raw)
    parts = re.split(r'(\d+)', t)
    nums = [i for i, x in enumerate(parts) if x.isdigit()]
    if not nums or len(nums) > 4:
        return [raw]
    out = []
    for combo in itertools.product(*[reads(parts[i]) for i in nums]):
        q = list(parts)
        for i, r in zip(nums, combo):
            q[i] = ' ' + r + ' '
        out.append(''.join(q))
    return out[:256] + [raw]
