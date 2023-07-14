# 1 "/Volume0/userhomes/weiz/ai4code/bikinie/p00304/C/expanded/s982975147.c"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "/Volume0/userhomes/weiz/ai4code/bikinie/p00304/C/expanded/s982975147.c"
# 10 "/Volume0/userhomes/weiz/ai4code/bikinie/p00304/C/expanded/s982975147.c"
typedef struct { char info, lock; int n, ch[10]; } T;
T tbl[1002];
char tr['Z'];

int calc(int id)
{
 int i, n;
 long long s = 0;
 T *t = tbl+id;

 if (t->lock) return 0;
 t->lock = 1;
 n = t->n;

 if (t->info & 1) {
  s = 1; for (i = 0; i < n; i++) s = s * (calc(t->ch[i])) % 1000000007;
 } else if (t->info & 2) {
  s = 0; for (i = 0; i < n; i++) s += calc(t->ch[i]);
  s %= 1000000007;
 } else if (t->info & 4) {
  s = 1; for (i = 0; i < n; i++) s = (s * (calc(t->ch[i]) + 1)) % 1000000007;
  s--; if (s < 0) s = 1000000007 -1;
 }
 if (t->info & 8) { if (++s == 1000000007) s = 0; }
 return (int)s;
}

int main()
{
 int n, i, a, b;
 char buf[10], *p;

 tr['E'] = 1, tr['A'] = 2, tr['R'] = 4, tr['?'] = 8;
 scanf("%d", &n);
 for (i = 1; i <= n; i++) {
  scanf("%s", buf);
  p = buf; while (*p) tbl[i].info |= tr[*p++];
 }
 for (i = 1; i < n; i++) {
  scanf("%d%d", &a, &b);
  tbl[a].ch[tbl[a].n++] = b;
 }
 printf("%d\n", calc(1));
}
