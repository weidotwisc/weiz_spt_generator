# 1 "/Volume0/userhomes/weiz/ai4code/bikinie/p00304/C/expanded/s851660239.c"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "/Volume0/userhomes/weiz/ai4code/bikinie/p00304/C/expanded/s851660239.c"






int n;
int from[1001],to[1001];
char node[1001][3];
int res[1001];

long long solve(int no)
{
  char *p;
  int i;
  long long acc;

  p=&node[no][0];


  if(*p=='E')
    {
      for(i=0,acc=1;i<n-1;i++)
 if(from[i]==no)
   acc = (acc * solve(to[i])) % 1000000007;
      if(p[1]=='?')
   acc = (acc + 1) % 1000000007;
    }

  if(*p=='R')
    {
      for(i=0,acc=1;i<n-1;i++)
 if(from[i]==no)
   {
     acc = (acc * (1+solve(to[i]))) % 1000000007;

   }
      if(p[1]!='?')
 acc = (acc - 1) % 1000000007;
    }

  if(*p=='A')
    {
      for(i=0,acc=0;i<n-1;i++)
 if(from[i]==no)
   {
     acc = (acc + solve(to[i])) % 1000000007;
   }
      if(p[1]=='?')
 acc = (acc + 1) % 1000000007;
    }
  res[no]=acc;
  return(acc);
}
dump()
{
  int i;
  for(i=1;i<=n;i++)
    printf("%d: %d\n",i,res[i]);
}
int main()
{
  int i,ret;

  scanf("%d",&n);
  for(i=1;i<=n;i++)
    scanf("%s",&node[i][0]);

  for(i=0;i<n;i++)
    scanf("%d %d",&from[i],&to[i]);
  ret=solve(1);



  printf("%d\n",ret);
  return(0);
}
